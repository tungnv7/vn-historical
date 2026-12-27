-- ============================================================================
-- DATABASE: vn_historical
-- DBMS: PostgreSQL (13+)
-- MUC DICH: Quan ly dong lich su Viet Nam
-- PHIEN BAN: V1.1 - Khoi tao schema (da toi uu toan ven du lieu & hieu nang)
-- ============================================================================
-- Tao database rieng truoc neu chua co:
--   CREATE DATABASE vn_historical;
-- Sau do ket noi vao vn_historical va chay TOAN BO file nay.
-- Script duoc boc trong transaction: neu co loi, rollback toan bo thay doi.
-- Quy uoc:
--   - Ten bang: tb_<ten_bang>, ten cot: snake_case tieng Viet khong dau.
--   - Nam TCN luu bang so nguyen am (vd: -2879 = 2879 TCN). Khong dung nam 0.
-- ============================================================================

BEGIN;

-- ============================================================================
-- NHOM 0: KHOI TAO EXTENSION VA HAM DUNG CHUNG
-- ============================================================================

CREATE EXTENSION IF NOT EXISTS unaccent WITH SCHEMA public;
CREATE EXTENSION IF NOT EXISTS pg_trgm WITH SCHEMA public;

-- Ham tu dong cap nhat ngay_cap_nhat khi UPDATE.
CREATE OR REPLACE FUNCTION fn_cap_nhat_thoi_gian()
RETURNS TRIGGER AS $$
BEGIN
    NEW.ngay_cap_nhat = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Ham chuan hoa chuoi tim kiem (bo dau + chu thuong), IMMUTABLE de dung duoc
-- trong GIN index (pg_trgm). Dung 2 tham so regdictionary co schema tuong minh
-- de dam bao tinh IMMUTABLE an toan tren PostgreSQL.
CREATE OR REPLACE FUNCTION fn_chuan_hoa_tim_kiem(input TEXT)
RETURNS TEXT
LANGUAGE sql
IMMUTABLE
PARALLEL SAFE
AS $$
    SELECT LOWER(public.unaccent('public.unaccent'::regdictionary, COALESCE(input, '')));
$$;

-- ============================================================================
-- NHOM 1: KHUNG THOI GIAN (THOI KY & TRIEU DAI)
-- ============================================================================

-- 1.1. Bang thoi ky
CREATE TABLE tb_thoi_ky (
    id              BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ten_thoi_ky     VARCHAR(150) NOT NULL,
    slug            VARCHAR(180) NOT NULL UNIQUE,
    nam_bat_dau     INT NOT NULL,
    nam_ket_thuc    INT,
    tom_tat         TEXT,
    mo_ta           TEXT,
    thu_tu_hien_thi INT NOT NULL DEFAULT 0,
    trang_thai      VARCHAR(20) NOT NULL DEFAULT 'CONG_KHAI',
    ngay_tao        TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    ngay_cap_nhat   TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT chk_thoi_ky_nam CHECK (
        nam_bat_dau <> 0
        AND (nam_ket_thuc IS NULL OR nam_ket_thuc <> 0)
        AND (nam_ket_thuc IS NULL OR nam_ket_thuc >= nam_bat_dau)
    ),
    CONSTRAINT chk_thoi_ky_trang_thai
        CHECK (trang_thai IN ('NHAP', 'CONG_KHAI', 'AN'))
);

COMMENT ON TABLE tb_thoi_ky IS
'Quản lý các thời kỳ lịch sử Việt Nam, ví dụ: thời kỳ dựng nước, Bắc thuộc, phong kiến độc lập, cận đại và hiện đại.';
COMMENT ON COLUMN tb_thoi_ky.nam_bat_dau IS
'Năm bắt đầu thời kỳ. Số âm biểu thị năm trước Công nguyên. Không sử dụng năm 0.';
COMMENT ON COLUMN tb_thoi_ky.nam_ket_thuc IS
'Năm kết thúc thời kỳ. Để NULL nếu thời kỳ chưa xác định được thời điểm kết thúc.';
COMMENT ON COLUMN tb_thoi_ky.thu_tu_hien_thi IS
'Thứ tự ưu tiên hiển thị trên giao diện, dùng để sắp xếp các thời kỳ.';

-- 1.2. Bang trieu dai
CREATE TABLE tb_trieu_dai (
    id              BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    thoi_ky_id      BIGINT NOT NULL
        REFERENCES tb_thoi_ky(id) ON DELETE RESTRICT,
    ten_trieu_dai   VARCHAR(150) NOT NULL,
    slug            VARCHAR(180) NOT NULL UNIQUE,
    kinh_do         VARCHAR(150),
    nguoi_sang_lap  VARCHAR(150),
    nam_bat_dau     INT NOT NULL,
    nam_ket_thuc    INT,
    tom_tat         TEXT,
    mo_ta           TEXT,
    anh_dai_dien    VARCHAR(500),
    trang_thai      VARCHAR(20) NOT NULL DEFAULT 'CONG_KHAI',
    thu_tu_hien_thi INT NOT NULL DEFAULT 0,
    ngay_tao        TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    ngay_cap_nhat   TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT chk_trieu_dai_nam CHECK (
        nam_bat_dau <> 0
        AND (nam_ket_thuc IS NULL OR nam_ket_thuc <> 0)
        AND (nam_ket_thuc IS NULL OR nam_ket_thuc >= nam_bat_dau)
    ),
    CONSTRAINT chk_trieu_dai_trang_thai
        CHECK (trang_thai IN ('NHAP', 'CONG_KHAI', 'AN'))
);

COMMENT ON TABLE tb_trieu_dai IS
'Lưu thông tin các triều đại và liên kết mỗi triều đại với một thời kỳ lịch sử.';
COMMENT ON COLUMN tb_trieu_dai.kinh_do IS
'Tên kinh đô hoặc trung tâm chính trị của triều đại. Có thể diễn giải chi tiết hơn trong phần mô tả.';
COMMENT ON COLUMN tb_trieu_dai.nguoi_sang_lap IS
'Tên người sáng lập triều đại (thông tin mô tả nhanh). Quan hệ nhân vật chính thức quản lý qua tb_nhan_vat_trieu_dai.';
COMMENT ON COLUMN tb_trieu_dai.anh_dai_dien IS
'URL ảnh đại diện hiển thị nhanh (cache). Danh sách media chi tiết quản lý trong tb_tai_lieu_hinh_anh.';

-- ============================================================================
-- NHOM 2: DIA DANH, NHAN VAT VA SU KIEN
-- ============================================================================

-- 2.1. Bang dia danh
CREATE TABLE tb_dia_danh (
    id              BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ten_dia_danh    VARCHAR(180) NOT NULL,
    slug            VARCHAR(200) NOT NULL UNIQUE,
    ten_co          TEXT,
    loai_dia_danh   VARCHAR(30),
    tinh_thanh      VARCHAR(100),
    dia_chi         VARCHAR(300),
    vi_do           NUMERIC(9,6),
    kinh_do         NUMERIC(9,6),
    mo_ta           TEXT,
    anh_dai_dien    VARCHAR(500),
    ngay_tao        TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    ngay_cap_nhat   TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT chk_dia_danh_loai CHECK (
        loai_dia_danh IS NULL OR loai_dia_danh IN (
            'CHIEN_TRUONG', 'DI_TICH', 'THANH_CO', 'KINH_DO',
            'TINH_THANH', 'LANG_MO', 'BAO_TANG', 'KHAC'
        )
    ),
    CONSTRAINT chk_dia_danh_vi_do
        CHECK (vi_do IS NULL OR vi_do BETWEEN -90 AND 90),
    CONSTRAINT chk_dia_danh_kinh_do
        CHECK (kinh_do IS NULL OR kinh_do BETWEEN -180 AND 180)
);

COMMENT ON TABLE tb_dia_danh IS
'Lưu trữ các địa danh lịch sử như kinh đô, chiến trường, di tích, thành cổ, lăng mộ và bảo tàng.';
COMMENT ON COLUMN tb_dia_danh.ten_co IS
'Các tên gọi cổ hoặc tên khác (mô tả nhanh). Dùng bảng tb_ten_dia_danh_lich_su khi cần quản lý mốc thời gian từng tên.';
COMMENT ON COLUMN tb_dia_danh.vi_do IS 'Vĩ độ địa lý theo hệ tọa độ WGS84.';
COMMENT ON COLUMN tb_dia_danh.kinh_do IS 'Kinh độ địa lý theo hệ tọa độ WGS84.';

-- 2.2. Lich su ten dia danh
CREATE TABLE tb_ten_dia_danh_lich_su (
    id              BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    dia_danh_id     BIGINT NOT NULL
        REFERENCES tb_dia_danh(id) ON DELETE CASCADE,
    ten_dia_danh    VARCHAR(180) NOT NULL,
    nam_bat_dau     INT,
    nam_ket_thuc    INT,
    ghi_chu         TEXT,
    ngay_tao        TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT chk_ten_dd_nam CHECK (
        (nam_bat_dau IS NULL OR nam_bat_dau <> 0)
        AND (nam_ket_thuc IS NULL OR nam_ket_thuc <> 0)
        AND (nam_bat_dau IS NULL OR nam_ket_thuc IS NULL
             OR nam_ket_thuc >= nam_bat_dau)
    )
);

COMMENT ON TABLE tb_ten_dia_danh_lich_su IS
'Lưu các tên gọi của một địa danh qua từng giai đoạn lịch sử (ví dụ: Đại La -> Thăng Long -> Đông Kinh -> Hà Nội).';
COMMENT ON COLUMN tb_ten_dia_danh_lich_su.nam_bat_dau IS 'Năm bắt đầu sử dụng tên gọi. NULL nếu chưa xác định.';
COMMENT ON COLUMN tb_ten_dia_danh_lich_su.nam_ket_thuc IS 'Năm kết thúc sử dụng tên gọi. NULL nếu chưa xác định hoặc còn dùng.';

-- 2.3. Bang nhan vat
-- Luu y: Moi quan he nhan vat - dia danh (que quan, noi sinh, noi tho tu,
-- lang mo, noi hoat dong...) duoc quan ly tap trung tai tb_nhan_vat_dia_danh
-- de giu mot nguon su that duy nhat (single source of truth).
CREATE TABLE tb_nhan_vat (
    id                  BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ho_ten              VARCHAR(180) NOT NULL,
    slug                VARCHAR(200) NOT NULL UNIQUE,
    ten_khac            TEXT,
    nam_sinh            INT,
    nam_mat             INT,
    nam_sinh_uoc_luong  BOOLEAN NOT NULL DEFAULT FALSE,
    nam_mat_uoc_luong   BOOLEAN NOT NULL DEFAULT FALSE,
    phan_loai           VARCHAR(40),
    tieu_su             TEXT,
    dong_gop            TEXT,
    anh_chan_dung       VARCHAR(500),
    trang_thai          VARCHAR(20) NOT NULL DEFAULT 'CONG_KHAI',
    ngay_tao            TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    ngay_cap_nhat       TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT chk_nhan_vat_nam CHECK (
        (nam_sinh IS NULL OR nam_sinh <> 0)
        AND (nam_mat IS NULL OR nam_mat <> 0)
        AND (nam_sinh IS NULL OR nam_mat IS NULL OR nam_mat >= nam_sinh)
    ),
    CONSTRAINT chk_nhan_vat_phan_loai CHECK (
        phan_loai IS NULL OR phan_loai IN (
            'VUA_CHUA', 'HOANG_HAU', 'TUONG_LINH', 'QUAN_LAI',
            'DANH_SI', 'NHA_CACH_MANG', 'NHA_CHINH_TRI',
            'DANH_NHAN_VAN_HOA', 'NHA_KHOA_HOC', 'KHAC'
        )
    ),
    CONSTRAINT chk_nhan_vat_trang_thai
        CHECK (trang_thai IN ('NHAP', 'CONG_KHAI', 'AN'))
);

COMMENT ON TABLE tb_nhan_vat IS
'Lưu thông tin các nhân vật lịch sử. Liên kết địa danh (quê quán, nơi thờ tự, lăng mộ, nơi hoạt động) nằm ở tb_nhan_vat_dia_danh.';
COMMENT ON COLUMN tb_nhan_vat.nam_sinh IS 'Năm sinh. Năm TCN dùng số âm. NULL nếu không rõ.';
COMMENT ON COLUMN tb_nhan_vat.nam_mat IS 'Năm mất. NULL nếu không rõ hoặc nhân vật còn sống.';
COMMENT ON COLUMN tb_nhan_vat.nam_sinh_uoc_luong IS 'TRUE nếu năm sinh ước lượng hoặc chưa thống nhất giữa các sử liệu.';
COMMENT ON COLUMN tb_nhan_vat.nam_mat_uoc_luong IS 'TRUE nếu năm mất ước lượng hoặc chưa thống nhất giữa các sử liệu.';

-- 2.4. Bang su kien
CREATE TABLE tb_su_kien (
    id                      BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    thoi_ky_id              BIGINT NOT NULL
        REFERENCES tb_thoi_ky(id) ON DELETE RESTRICT,
    trieu_dai_id            BIGINT
        REFERENCES tb_trieu_dai(id) ON DELETE SET NULL,
    ten_su_kien             VARCHAR(255) NOT NULL,
    slug                    VARCHAR(280) NOT NULL UNIQUE,
    loai_su_kien            VARCHAR(40) NOT NULL,
    nam_bat_dau             INT NOT NULL,
    thang_bat_dau           SMALLINT,
    ngay_bat_dau            SMALLINT,
    nam_ket_thuc            INT,
    thang_ket_thuc          SMALLINT,
    ngay_ket_thuc           SMALLINT,
    moc_thoi_gian_uoc_luong BOOLEAN NOT NULL DEFAULT FALSE,
    tom_tat                 TEXT,
    noi_dung                TEXT,
    y_nghia_lich_su         TEXT,
    anh_dai_dien            VARCHAR(500),
    trang_thai              VARCHAR(20) NOT NULL DEFAULT 'CONG_KHAI',
    thu_tu_hien_thi         INT NOT NULL DEFAULT 0,
    ngay_tao                TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    ngay_cap_nhat           TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT chk_su_kien_loai CHECK (loai_su_kien IN (
        'TRAN_DANH', 'KHOI_NGHIA', 'CHINH_TRI', 'VAN_HOA',
        'NGOAI_GIAO', 'CAI_CACH', 'KINH_TE', 'KHOA_HOC', 'XA_HOI', 'KHAC'
    )),
    CONSTRAINT chk_su_kien_nam CHECK (
        nam_bat_dau <> 0
        AND (nam_ket_thuc IS NULL OR nam_ket_thuc <> 0)
        AND (nam_ket_thuc IS NULL OR nam_ket_thuc >= nam_bat_dau)
    ),
    CONSTRAINT chk_su_kien_thang_bd
        CHECK (thang_bat_dau IS NULL OR thang_bat_dau BETWEEN 1 AND 12),
    CONSTRAINT chk_su_kien_ngay_bd
        CHECK (ngay_bat_dau IS NULL OR ngay_bat_dau BETWEEN 1 AND 31),
    CONSTRAINT chk_su_kien_thang_kt
        CHECK (thang_ket_thuc IS NULL OR thang_ket_thuc BETWEEN 1 AND 12),
    CONSTRAINT chk_su_kien_ngay_kt
        CHECK (ngay_ket_thuc IS NULL OR ngay_ket_thuc BETWEEN 1 AND 31),
    CONSTRAINT chk_su_kien_ngay_thang_bd
        CHECK (ngay_bat_dau IS NULL OR thang_bat_dau IS NOT NULL),
    CONSTRAINT chk_su_kien_ngay_thang_kt
        CHECK (ngay_ket_thuc IS NULL OR thang_ket_thuc IS NOT NULL),
    CONSTRAINT chk_su_kien_thang_nam_kt
        CHECK (thang_ket_thuc IS NULL OR nam_ket_thuc IS NOT NULL),
    CONSTRAINT chk_su_kien_thoi_gian_ket_thuc CHECK (
        nam_ket_thuc IS NULL
        OR nam_ket_thuc > nam_bat_dau
        OR (
            nam_ket_thuc = nam_bat_dau
            AND (thang_bat_dau IS NULL OR thang_ket_thuc IS NULL OR thang_ket_thuc >= thang_bat_dau)
            AND (
                thang_bat_dau IS NULL OR thang_ket_thuc IS NULL
                OR thang_ket_thuc > thang_bat_dau
                OR ngay_bat_dau IS NULL OR ngay_ket_thuc IS NULL
                OR ngay_ket_thuc >= ngay_bat_dau
            )
        )
    ),
    CONSTRAINT chk_su_kien_trang_thai
        CHECK (trang_thai IN ('NHAP', 'CONG_KHAI', 'AN'))
);

COMMENT ON TABLE tb_su_kien IS
'Lưu các sự kiện lịch sử. Một sự kiện có thể diễn ra trong một ngày, một năm hoặc kéo dài qua nhiều năm.';
COMMENT ON COLUMN tb_su_kien.thoi_ky_id IS
'Thời kỳ lịch sử chứa sự kiện (bắt buộc để đảm bảo sự kiện luôn nằm trên dòng thời gian chuẩn).';
COMMENT ON COLUMN tb_su_kien.trieu_dai_id IS
'Triều đại liên quan trực tiếp đến sự kiện. Có thể NULL; tầng ứng dụng nên kiểm tra triều đại thuộc đúng thoi_ky_id.';
COMMENT ON COLUMN tb_su_kien.moc_thoi_gian_uoc_luong IS
'TRUE nếu thời điểm diễn ra sự kiện chưa xác định chính xác hoặc chỉ là ước lượng.';

-- ============================================================================
-- NHOM 3: CHI TIET SU KIEN VA CAC MOI QUAN HE
-- ============================================================================

-- 3.1. Chi tiet tran danh (quan he 1-1 voi tb_su_kien)
CREATE TABLE tb_chi_tiet_tran_danh (
    su_kien_id      BIGINT PRIMARY KEY REFERENCES tb_su_kien(id) ON DELETE CASCADE,
    phe_ta          VARCHAR(255),
    phe_dich        VARCHAR(255),
    luc_luong_ta    TEXT,
    luc_luong_dich  TEXT,
    ket_qua         VARCHAR(40),
    chien_thuat     TEXT,
    dien_bien       TEXT,
    ngay_tao        TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    ngay_cap_nhat   TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT chk_tran_danh_ket_qua CHECK (
        ket_qua IS NULL OR ket_qua IN (
            'THANG_LOI', 'THAT_BAI', 'BAT_PHAN_THANG_BAI',
            'RUT_LUI_CHIEN_LUOC', 'CHUA_RO'
        )
    )
);

COMMENT ON TABLE tb_chi_tiet_tran_danh IS
'Chứa thông tin chuyên sâu của sự kiện thuộc loại trận đánh (quan hệ 1-1 với tb_su_kien).';

-- 3.2. Su kien - Nhan vat
CREATE TABLE tb_su_kien_nhan_vat (
    su_kien_id      BIGINT NOT NULL REFERENCES tb_su_kien(id) ON DELETE CASCADE,
    nhan_vat_id     BIGINT NOT NULL REFERENCES tb_nhan_vat(id) ON DELETE CASCADE,
    vai_tro         VARCHAR(150),
    phe_tham_chien  VARCHAR(30),
    ghi_chu         TEXT,
    PRIMARY KEY (su_kien_id, nhan_vat_id),
    CONSTRAINT chk_sk_nv_phe CHECK (
        phe_tham_chien IS NULL OR phe_tham_chien IN (
            'PHE_TA', 'DONG_MINH', 'PHE_DICH', 'TRUNG_LAP', 'KHAC'
        )
    )
);

COMMENT ON TABLE tb_su_kien_nhan_vat IS
'Liên kết sự kiện với các nhân vật tham gia cùng vai trò và phe tham chiến.';

-- 3.3. Su kien - Dia danh
CREATE TABLE tb_su_kien_dia_danh (
    su_kien_id          BIGINT NOT NULL REFERENCES tb_su_kien(id) ON DELETE CASCADE,
    dia_danh_id         BIGINT NOT NULL REFERENCES tb_dia_danh(id) ON DELETE CASCADE,
    vai_tro_dia_diem    VARCHAR(120),
    ghi_chu             TEXT,
    PRIMARY KEY (su_kien_id, dia_danh_id)
);

COMMENT ON TABLE tb_su_kien_dia_danh IS
'Liên kết sự kiện với địa danh liên quan, phục vụ hiển thị bản đồ và thông tin địa điểm lịch sử.';

-- 3.4. Nhan vat - Dia danh (giu lai de ho tro da dia diem: que quan, tho tu, lang mo...)
CREATE TABLE tb_nhan_vat_dia_danh (
    nhan_vat_id     BIGINT NOT NULL REFERENCES tb_nhan_vat(id) ON DELETE CASCADE,
    dia_danh_id     BIGINT NOT NULL REFERENCES tb_dia_danh(id) ON DELETE CASCADE,
    loai_lien_ket   VARCHAR(30) NOT NULL,
    ghi_chu         TEXT,
    ngay_tao        TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    PRIMARY KEY (nhan_vat_id, dia_danh_id, loai_lien_ket),
    CONSTRAINT chk_nv_dd_loai CHECK (
        loai_lien_ket IN (
            'QUE_QUAN', 'NOI_SINH', 'NOI_MAT',
            'NOI_THO_TU', 'LANG_MO', 'NOI_HOAT_DONG', 'KHAC'
        )
    )
);

COMMENT ON TABLE tb_nhan_vat_dia_danh IS
'Liên kết nhân vật với các địa danh (quê quán, nơi sinh/mất, nơi thờ tự, lăng mộ, nơi hoạt động).';

-- 3.5. Nhan vat - Trieu dai (dung surrogate id de ho tro nhieu chuc danh/giai doan)
CREATE TABLE tb_nhan_vat_trieu_dai (
    id              BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nhan_vat_id     BIGINT NOT NULL REFERENCES tb_nhan_vat(id) ON DELETE CASCADE,
    trieu_dai_id    BIGINT NOT NULL REFERENCES tb_trieu_dai(id) ON DELETE CASCADE,
    chuc_danh       VARCHAR(150),
    nam_bat_dau     INT,
    nam_ket_thuc    INT,
    ghi_chu         TEXT,
    ngay_tao        TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT chk_nv_td_nam CHECK (
        (nam_bat_dau IS NULL OR nam_bat_dau <> 0)
        AND (nam_ket_thuc IS NULL OR nam_ket_thuc <> 0)
        AND (nam_bat_dau IS NULL OR nam_ket_thuc IS NULL
             OR nam_ket_thuc >= nam_bat_dau)
    )
);

COMMENT ON TABLE tb_nhan_vat_trieu_dai IS
'Liên kết nhân vật với triều đại cùng chức danh và giai đoạn. Cho phép nhiều bản ghi nếu nhân vật đảm nhiệm nhiều chức vụ qua các giai đoạn khác nhau.';

-- 3.6. Quan he giua cac nhan vat
CREATE TABLE tb_quan_he_nhan_vat (
    id                      BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nhan_vat_goc_id         BIGINT NOT NULL REFERENCES tb_nhan_vat(id) ON DELETE CASCADE,
    nhan_vat_lien_quan_id   BIGINT NOT NULL REFERENCES tb_nhan_vat(id) ON DELETE CASCADE,
    loai_quan_he            VARCHAR(40) NOT NULL,
    mo_ta                   VARCHAR(500),
    ngay_tao                TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT chk_qh_nv_khac_nhau
        CHECK (nhan_vat_goc_id <> nhan_vat_lien_quan_id),
    CONSTRAINT chk_qh_nv_loai CHECK (loai_quan_he IN (
        'CHA_CON', 'VO_CHONG', 'ANH_CHI_EM', 'THAY_TRO', 'VUA_TOI',
        'DONG_CHI', 'DOI_THU', 'DONG_MINH', 'HO_HANG', 'KHAC'
    )),
    CONSTRAINT uq_qh_nv UNIQUE (
        nhan_vat_goc_id, nhan_vat_lien_quan_id, loai_quan_he
    )
);

COMMENT ON TABLE tb_quan_he_nhan_vat IS
'Quản lý mạng lưới quan hệ nhân vật. Quan hệ có hướng (CHA_CON, THAY_TRO, VUA_TOI): đi từ nhan_vat_goc_id -> nhan_vat_lien_quan_id. Quan hệ đối xứng được chống trùng ngược bằng partial unique index.';

-- ============================================================================
-- NHOM 4: CHU DE, TAI LIEU/HINH ANH VA NGUON SU LIEU
-- ============================================================================

-- 4.1. Bang chu de
CREATE TABLE tb_chu_de (
    id              BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ten_chu_de      VARCHAR(120) NOT NULL UNIQUE,
    slug            VARCHAR(150) NOT NULL UNIQUE,
    mo_ta           TEXT,
    mau_hien_thi    VARCHAR(20),
    ngay_tao        TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

COMMENT ON TABLE tb_chu_de IS
'Lưu các chủ đề phân loại nội dung lịch sử (chống ngoại xâm, văn hóa, quân sự, chính trị, kinh tế...).';

-- 4.2 - 4.5. Lien ket chu de (FK that)
CREATE TABLE tb_chu_de_su_kien (
    chu_de_id   BIGINT NOT NULL REFERENCES tb_chu_de(id) ON DELETE CASCADE,
    su_kien_id  BIGINT NOT NULL REFERENCES tb_su_kien(id) ON DELETE CASCADE,
    PRIMARY KEY (chu_de_id, su_kien_id)
);

CREATE TABLE tb_chu_de_nhan_vat (
    chu_de_id   BIGINT NOT NULL REFERENCES tb_chu_de(id) ON DELETE CASCADE,
    nhan_vat_id BIGINT NOT NULL REFERENCES tb_nhan_vat(id) ON DELETE CASCADE,
    PRIMARY KEY (chu_de_id, nhan_vat_id)
);

CREATE TABLE tb_chu_de_dia_danh (
    chu_de_id   BIGINT NOT NULL REFERENCES tb_chu_de(id) ON DELETE CASCADE,
    dia_danh_id BIGINT NOT NULL REFERENCES tb_dia_danh(id) ON DELETE CASCADE,
    PRIMARY KEY (chu_de_id, dia_danh_id)
);

CREATE TABLE tb_chu_de_trieu_dai (
    chu_de_id       BIGINT NOT NULL REFERENCES tb_chu_de(id) ON DELETE CASCADE,
    trieu_dai_id    BIGINT NOT NULL REFERENCES tb_trieu_dai(id) ON DELETE CASCADE,
    PRIMARY KEY (chu_de_id, trieu_dai_id)
);

-- 4.6. Tai lieu, hinh anh va video - moi ban ghi thuoc dung mot doi tuong
CREATE TABLE tb_tai_lieu_hinh_anh (
    id                  BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    su_kien_id          BIGINT REFERENCES tb_su_kien(id) ON DELETE CASCADE,
    nhan_vat_id         BIGINT REFERENCES tb_nhan_vat(id) ON DELETE CASCADE,
    dia_danh_id         BIGINT REFERENCES tb_dia_danh(id) ON DELETE CASCADE,
    trieu_dai_id        BIGINT REFERENCES tb_trieu_dai(id) ON DELETE CASCADE,
    ten_tai_lieu        VARCHAR(255),
    duong_dan_tep       VARCHAR(1000) NOT NULL,
    chu_thich           TEXT,
    loai_phuong_tien    VARCHAR(20) NOT NULL DEFAULT 'HINH_ANH',
    thu_tu_hien_thi     INT NOT NULL DEFAULT 0,
    la_anh_dai_dien     BOOLEAN NOT NULL DEFAULT FALSE,
    nguon_ban_quyen     VARCHAR(255),
    ngay_tao            TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT chk_tl_ha_doi_tuong CHECK (
        num_nonnulls(su_kien_id, nhan_vat_id, dia_danh_id, trieu_dai_id) = 1
    ),
    CONSTRAINT chk_tl_ha_loai CHECK (loai_phuong_tien IN (
        'HINH_ANH', 'BAN_DO', 'VIDEO', 'AM_THANH', 'TAI_LIEU'
    ))
);

COMMENT ON TABLE tb_tai_lieu_hinh_anh IS
'Lưu hình ảnh, bản đồ, video, âm thanh và tài liệu đính kèm cho đúng một đối tượng lịch sử.';
COMMENT ON COLUMN tb_tai_lieu_hinh_anh.la_anh_dai_dien IS
'TRUE nếu là ảnh đại diện chính của đối tượng (ràng buộc tối đa 1 ảnh đại diện/đối tượng bằng partial unique index). Khi cập nhật nên đồng bộ cột anh_dai_dien/anh_chan_dung trên bảng chính.';

-- 4.7. Nguon su lieu
CREATE TABLE tb_nguon_su_lieu (
    id                  BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ten_nguon           VARCHAR(255) NOT NULL,
    tac_gia             VARCHAR(180),
    nha_xuat_ban        VARCHAR(180),
    nam_xuat_ban        INT,
    loai_nguon          VARCHAR(30),
    duong_dan_tham_khao VARCHAR(1000),
    ma_doi_chieu        VARCHAR(255),
    ghi_chu             TEXT,
    ngay_tao            TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT chk_nguon_nam_xuat_ban
        CHECK (nam_xuat_ban IS NULL OR nam_xuat_ban <> 0),
    CONSTRAINT chk_nguon_loai CHECK (
        loai_nguon IS NULL OR loai_nguon IN (
            'SACH', 'BAO', 'TAP_CHI', 'LUAN_AN', 'VAN_KIEN',
            'TRANG_WEB', 'TU_LIEU_GOC', 'KHAC'
        )
    )
);

COMMENT ON TABLE tb_nguon_su_lieu IS
'Lưu danh mục nguồn tài liệu tham khảo (sách, báo, văn kiện, luận án, trang web, tư liệu gốc).';
COMMENT ON COLUMN tb_nguon_su_lieu.ma_doi_chieu IS
'Định danh nguồn như ISBN, DOI hoặc mã tài liệu lưu trữ nếu có.';

-- 4.8 - 4.11. Lien ket nguon su lieu (FK that)
CREATE TABLE tb_lien_ket_su_lieu_su_kien (
    nguon_su_lieu_id    BIGINT NOT NULL REFERENCES tb_nguon_su_lieu(id) ON DELETE CASCADE,
    su_kien_id          BIGINT NOT NULL REFERENCES tb_su_kien(id) ON DELETE CASCADE,
    trich_dan_trang     VARCHAR(150),
    ghi_chu             TEXT,
    PRIMARY KEY (nguon_su_lieu_id, su_kien_id)
);

CREATE TABLE tb_lien_ket_su_lieu_nhan_vat (
    nguon_su_lieu_id    BIGINT NOT NULL REFERENCES tb_nguon_su_lieu(id) ON DELETE CASCADE,
    nhan_vat_id         BIGINT NOT NULL REFERENCES tb_nhan_vat(id) ON DELETE CASCADE,
    trich_dan_trang     VARCHAR(150),
    ghi_chu             TEXT,
    PRIMARY KEY (nguon_su_lieu_id, nhan_vat_id)
);

CREATE TABLE tb_lien_ket_su_lieu_dia_danh (
    nguon_su_lieu_id    BIGINT NOT NULL REFERENCES tb_nguon_su_lieu(id) ON DELETE CASCADE,
    dia_danh_id         BIGINT NOT NULL REFERENCES tb_dia_danh(id) ON DELETE CASCADE,
    trich_dan_trang     VARCHAR(150),
    ghi_chu             TEXT,
    PRIMARY KEY (nguon_su_lieu_id, dia_danh_id)
);

CREATE TABLE tb_lien_ket_su_lieu_trieu_dai (
    nguon_su_lieu_id    BIGINT NOT NULL REFERENCES tb_nguon_su_lieu(id) ON DELETE CASCADE,
    trieu_dai_id        BIGINT NOT NULL REFERENCES tb_trieu_dai(id) ON DELETE CASCADE,
    trich_dan_trang     VARCHAR(150),
    ghi_chu             TEXT,
    PRIMARY KEY (nguon_su_lieu_id, trieu_dai_id)
);

-- ============================================================================
-- NHOM 5: NGUOI DUNG, YEU THICH VA BINH LUAN
-- ============================================================================

-- 5.1. Nguoi dung
CREATE TABLE tb_nguoi_dung (
    id                  BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ten_dang_nhap       VARCHAR(50) NOT NULL,
    email               VARCHAR(180) NOT NULL,
    mat_khau_hash       VARCHAR(255) NOT NULL,
    ho_ten              VARCHAR(150),
    anh_dai_dien        VARCHAR(500),
    vai_tro             VARCHAR(20) NOT NULL DEFAULT 'NGUOI_DUNG',
    dang_hoat_dong      BOOLEAN NOT NULL DEFAULT TRUE,
    email_da_xac_thuc   BOOLEAN NOT NULL DEFAULT FALSE,
    lan_dang_nhap_cuoi  TIMESTAMPTZ,
    ngay_tao            TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    ngay_cap_nhat       TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT chk_nguoi_dung_ten_dn
        CHECK (LENGTH(TRIM(ten_dang_nhap)) >= 3),
    CONSTRAINT chk_nguoi_dung_email
        CHECK (LENGTH(TRIM(email)) > 3 AND POSITION('@' IN email) > 1),
    CONSTRAINT chk_nguoi_dung_vai_tro CHECK (
        vai_tro IN ('NGUOI_DUNG', 'BIEN_TAP_VIEN', 'QUAN_TRI')
    )
);

COMMENT ON TABLE tb_nguoi_dung IS
'Lưu tài khoản người dùng, thông tin xác thực và phân quyền truy cập hệ thống.';
COMMENT ON COLUMN tb_nguoi_dung.mat_khau_hash IS
'Chỉ lưu mật khẩu đã băm bằng Argon2id hoặc bcrypt. Tuyệt đối không lưu plaintext.';

-- 5.2. Yeu thich
CREATE TABLE tb_yeu_thich (
    id              BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nguoi_dung_id   BIGINT NOT NULL REFERENCES tb_nguoi_dung(id) ON DELETE CASCADE,
    su_kien_id      BIGINT REFERENCES tb_su_kien(id) ON DELETE CASCADE,
    nhan_vat_id     BIGINT REFERENCES tb_nhan_vat(id) ON DELETE CASCADE,
    dia_danh_id     BIGINT REFERENCES tb_dia_danh(id) ON DELETE CASCADE,
    trieu_dai_id    BIGINT REFERENCES tb_trieu_dai(id) ON DELETE CASCADE,
    ngay_tao        TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT chk_yeu_thich_doi_tuong CHECK (
        num_nonnulls(su_kien_id, nhan_vat_id, dia_danh_id, trieu_dai_id) = 1
    )
);

COMMENT ON TABLE tb_yeu_thich IS
'Lưu danh sách sự kiện, nhân vật, địa danh và triều đại người dùng yêu thích.';

-- 5.3. Binh luan
CREATE TABLE tb_binh_luan (
    id                  BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nguoi_dung_id       BIGINT NOT NULL REFERENCES tb_nguoi_dung(id) ON DELETE CASCADE,
    su_kien_id          BIGINT REFERENCES tb_su_kien(id) ON DELETE CASCADE,
    nhan_vat_id         BIGINT REFERENCES tb_nhan_vat(id) ON DELETE CASCADE,
    dia_danh_id         BIGINT REFERENCES tb_dia_danh(id) ON DELETE CASCADE,
    trieu_dai_id        BIGINT REFERENCES tb_trieu_dai(id) ON DELETE CASCADE,
    binh_luan_cha_id    BIGINT REFERENCES tb_binh_luan(id) ON DELETE CASCADE,
    noi_dung            TEXT NOT NULL,
    trang_thai          VARCHAR(20) NOT NULL DEFAULT 'CHO_DUYET',
    ngay_tao            TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    ngay_cap_nhat       TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT chk_binh_luan_doi_tuong CHECK (
        num_nonnulls(su_kien_id, nhan_vat_id, dia_danh_id, trieu_dai_id) = 1
    ),
    CONSTRAINT chk_binh_luan_noi_dung CHECK (LENGTH(TRIM(noi_dung)) > 0),
    CONSTRAINT chk_binh_luan_trang_thai
        CHECK (trang_thai IN ('HIEN_THI', 'AN', 'CHO_DUYET')),
    CONSTRAINT chk_binh_luan_cha
        CHECK (binh_luan_cha_id IS NULL OR binh_luan_cha_id <> id)
);

COMMENT ON TABLE tb_binh_luan IS
'Lưu bình luận của người dùng. Trigger trg_tb_binh_luan_kiem_tra_cha đảm bảo bình luận trả lời thuộc cùng đối tượng với bình luận cha.';

-- Ham kiem tra binh luan cha phai cung doi tuong voi binh luan con
CREATE OR REPLACE FUNCTION fn_kiem_tra_binh_luan_cha()
RETURNS TRIGGER AS $$
DECLARE
    v_cha tb_binh_luan%ROWTYPE;
BEGIN
    IF NEW.binh_luan_cha_id IS NOT NULL THEN
        SELECT * INTO v_cha
        FROM tb_binh_luan
        WHERE id = NEW.binh_luan_cha_id;

        IF v_cha.su_kien_id IS DISTINCT FROM NEW.su_kien_id
           OR v_cha.nhan_vat_id IS DISTINCT FROM NEW.nhan_vat_id
           OR v_cha.dia_danh_id IS DISTINCT FROM NEW.dia_danh_id
           OR v_cha.trieu_dai_id IS DISTINCT FROM NEW.trieu_dai_id
        THEN
            RAISE EXCEPTION 'Bình luận trả lời phải thuộc cùng đối tượng với bình luận cha';
        END IF;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- ============================================================================
-- NHOM 6: INDEX TOI UU TRUY VAN VA RANG BUOC DUY NHAT
-- ============================================================================

-- 6.1. Thoi ky va trieu dai
CREATE INDEX idx_thoi_ky_thu_tu ON tb_thoi_ky (thu_tu_hien_thi, nam_bat_dau);
CREATE INDEX idx_thoi_ky_trang_thai ON tb_thoi_ky (trang_thai);
CREATE INDEX idx_trieu_dai_thoi_ky ON tb_trieu_dai (thoi_ky_id, nam_bat_dau);
CREATE INDEX idx_trieu_dai_nam ON tb_trieu_dai (nam_bat_dau, nam_ket_thuc);
CREATE INDEX idx_trieu_dai_trang_thai ON tb_trieu_dai (trang_thai);

-- 6.2. Su kien (timeline cong khai + tim kiem khong dau bang GIN pg_trgm)
CREATE INDEX idx_su_kien_timeline_cong_khai ON tb_su_kien (
    nam_bat_dau, thang_bat_dau NULLS LAST, ngay_bat_dau NULLS LAST, id
) WHERE trang_thai = 'CONG_KHAI';
CREATE INDEX idx_su_kien_thoi_ky ON tb_su_kien (thoi_ky_id);
CREATE INDEX idx_su_kien_trieu_dai ON tb_su_kien (trieu_dai_id);
CREATE INDEX idx_su_kien_loai ON tb_su_kien (loai_su_kien);
CREATE INDEX idx_su_kien_trang_thai ON tb_su_kien (trang_thai);
CREATE INDEX idx_su_kien_ten_search_trgm
    ON tb_su_kien USING GIN (fn_chuan_hoa_tim_kiem(ten_su_kien) gin_trgm_ops);

-- 6.3. Nhan vat
CREATE INDEX idx_nhan_vat_ten_search_trgm
    ON tb_nhan_vat USING GIN (fn_chuan_hoa_tim_kiem(ho_ten) gin_trgm_ops);
CREATE INDEX idx_nhan_vat_phan_loai ON tb_nhan_vat (phan_loai);
CREATE INDEX idx_nhan_vat_trang_thai ON tb_nhan_vat (trang_thai);

-- 6.4. Dia danh
CREATE INDEX idx_dia_danh_ten_search_trgm
    ON tb_dia_danh USING GIN (fn_chuan_hoa_tim_kiem(ten_dia_danh) gin_trgm_ops);
CREATE INDEX idx_dia_danh_tinh ON tb_dia_danh (tinh_thanh);
CREATE INDEX idx_ten_dd_lich_su ON tb_ten_dia_danh_lich_su (dia_danh_id, nam_bat_dau);

-- 6.5. Bang lien ket nhieu-nhieu
CREATE INDEX idx_sk_nv_nhan_vat ON tb_su_kien_nhan_vat (nhan_vat_id);
CREATE INDEX idx_sk_dd_dia_danh ON tb_su_kien_dia_danh (dia_danh_id);
CREATE INDEX idx_nv_dd_dia_danh ON tb_nhan_vat_dia_danh (dia_danh_id);
CREATE INDEX idx_nv_td_nv_td ON tb_nhan_vat_trieu_dai (nhan_vat_id, trieu_dai_id);
CREATE INDEX idx_nv_td_trieu_dai ON tb_nhan_vat_trieu_dai (trieu_dai_id);

-- 6.6. Quan he giua nhan vat (chan trung nguoc cho quan he doi xung)
CREATE INDEX idx_qh_nv_goc ON tb_quan_he_nhan_vat (nhan_vat_goc_id);
CREATE INDEX idx_qh_nv_lien_quan ON tb_quan_he_nhan_vat (nhan_vat_lien_quan_id);
CREATE UNIQUE INDEX uq_qh_nv_doi_xung
    ON tb_quan_he_nhan_vat (
        LEAST(nhan_vat_goc_id, nhan_vat_lien_quan_id),
        GREATEST(nhan_vat_goc_id, nhan_vat_lien_quan_id),
        loai_quan_he
    )
    WHERE loai_quan_he IN (
        'VO_CHONG', 'ANH_CHI_EM', 'DONG_CHI', 'DOI_THU', 'DONG_MINH', 'HO_HANG'
    );

-- 6.7. Chu de
CREATE INDEX idx_cd_su_kien_sk ON tb_chu_de_su_kien (su_kien_id);
CREATE INDEX idx_cd_nhan_vat_nv ON tb_chu_de_nhan_vat (nhan_vat_id);
CREATE INDEX idx_cd_dia_danh_dd ON tb_chu_de_dia_danh (dia_danh_id);
CREATE INDEX idx_cd_trieu_dai_td ON tb_chu_de_trieu_dai (trieu_dai_id);

-- 6.8. Tai lieu / hinh anh (toi da 1 anh dai dien cho moi doi tuong)
CREATE INDEX idx_tl_su_kien ON tb_tai_lieu_hinh_anh (su_kien_id, thu_tu_hien_thi)
    WHERE su_kien_id IS NOT NULL;
CREATE INDEX idx_tl_nhan_vat ON tb_tai_lieu_hinh_anh (nhan_vat_id, thu_tu_hien_thi)
    WHERE nhan_vat_id IS NOT NULL;
CREATE INDEX idx_tl_dia_danh ON tb_tai_lieu_hinh_anh (dia_danh_id, thu_tu_hien_thi)
    WHERE dia_danh_id IS NOT NULL;
CREATE INDEX idx_tl_trieu_dai ON tb_tai_lieu_hinh_anh (trieu_dai_id, thu_tu_hien_thi)
    WHERE trieu_dai_id IS NOT NULL;

CREATE UNIQUE INDEX uq_tl_dai_dien_su_kien
    ON tb_tai_lieu_hinh_anh (su_kien_id)
    WHERE la_anh_dai_dien = TRUE AND su_kien_id IS NOT NULL;
CREATE UNIQUE INDEX uq_tl_dai_dien_nhan_vat
    ON tb_tai_lieu_hinh_anh (nhan_vat_id)
    WHERE la_anh_dai_dien = TRUE AND nhan_vat_id IS NOT NULL;
CREATE UNIQUE INDEX uq_tl_dai_dien_dia_danh
    ON tb_tai_lieu_hinh_anh (dia_danh_id)
    WHERE la_anh_dai_dien = TRUE AND dia_danh_id IS NOT NULL;
CREATE UNIQUE INDEX uq_tl_dai_dien_trieu_dai
    ON tb_tai_lieu_hinh_anh (trieu_dai_id)
    WHERE la_anh_dai_dien = TRUE AND trieu_dai_id IS NOT NULL;

-- 6.9. Nguon su lieu
CREATE INDEX idx_lk_sl_sk ON tb_lien_ket_su_lieu_su_kien (su_kien_id);
CREATE INDEX idx_lk_sl_nv ON tb_lien_ket_su_lieu_nhan_vat (nhan_vat_id);
CREATE INDEX idx_lk_sl_dd ON tb_lien_ket_su_lieu_dia_danh (dia_danh_id);
CREATE INDEX idx_lk_sl_td ON tb_lien_ket_su_lieu_trieu_dai (trieu_dai_id);

-- 6.10. Nguoi dung: unique khong phan biet chu hoa/thuong
CREATE UNIQUE INDEX uq_nguoi_dung_ten_dang_nhap_lower
    ON tb_nguoi_dung (LOWER(ten_dang_nhap));
CREATE UNIQUE INDEX uq_nguoi_dung_email_lower
    ON tb_nguoi_dung (LOWER(email));

-- 6.11. Yeu thich: moi nguoi dung chi yeu thich mot doi tuong mot lan
CREATE UNIQUE INDEX uq_yeu_thich_su_kien
    ON tb_yeu_thich (nguoi_dung_id, su_kien_id) WHERE su_kien_id IS NOT NULL;
CREATE UNIQUE INDEX uq_yeu_thich_nhan_vat
    ON tb_yeu_thich (nguoi_dung_id, nhan_vat_id) WHERE nhan_vat_id IS NOT NULL;
CREATE UNIQUE INDEX uq_yeu_thich_dia_danh
    ON tb_yeu_thich (nguoi_dung_id, dia_danh_id) WHERE dia_danh_id IS NOT NULL;
CREATE UNIQUE INDEX uq_yeu_thich_trieu_dai
    ON tb_yeu_thich (nguoi_dung_id, trieu_dai_id) WHERE trieu_dai_id IS NOT NULL;
CREATE INDEX idx_yeu_thich_nguoi_dung
    ON tb_yeu_thich (nguoi_dung_id, ngay_tao DESC);

-- 6.12. Binh luan
CREATE INDEX idx_binh_luan_su_kien ON tb_binh_luan (su_kien_id, ngay_tao DESC)
    WHERE su_kien_id IS NOT NULL;
CREATE INDEX idx_binh_luan_nhan_vat ON tb_binh_luan (nhan_vat_id, ngay_tao DESC)
    WHERE nhan_vat_id IS NOT NULL;
CREATE INDEX idx_binh_luan_dia_danh ON tb_binh_luan (dia_danh_id, ngay_tao DESC)
    WHERE dia_danh_id IS NOT NULL;
CREATE INDEX idx_binh_luan_trieu_dai ON tb_binh_luan (trieu_dai_id, ngay_tao DESC)
    WHERE trieu_dai_id IS NOT NULL;
CREATE INDEX idx_binh_luan_cha ON tb_binh_luan (binh_luan_cha_id);
CREATE INDEX idx_binh_luan_nguoi_dung ON tb_binh_luan (nguoi_dung_id, ngay_tao DESC);
CREATE INDEX idx_binh_luan_trang_thai ON tb_binh_luan (trang_thai, ngay_tao DESC);

-- ============================================================================
-- NHOM 7: TRIGGER
-- ============================================================================

DO $$
DECLARE
    ten_bang TEXT;
BEGIN
    FOREACH ten_bang IN ARRAY ARRAY[
        'tb_thoi_ky',
        'tb_trieu_dai',
        'tb_dia_danh',
        'tb_nhan_vat',
        'tb_su_kien',
        'tb_chi_tiet_tran_danh',
        'tb_nguoi_dung',
        'tb_binh_luan'
    ]
    LOOP
        EXECUTE FORMAT(
            'CREATE TRIGGER %I BEFORE UPDATE ON %I '
            'FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_thoi_gian()',
            'trg_' || ten_bang || '_cap_nhat',
            ten_bang
        );
    END LOOP;
END;
$$;

CREATE TRIGGER trg_tb_binh_luan_kiem_tra_cha
    BEFORE INSERT OR UPDATE OF binh_luan_cha_id, su_kien_id, nhan_vat_id, dia_danh_id, trieu_dai_id
    ON tb_binh_luan
    FOR EACH ROW EXECUTE FUNCTION fn_kiem_tra_binh_luan_cha();

COMMIT;

-- ============================================================================
-- KET THUC SCHEMA V1.1
-- ============================================================================
