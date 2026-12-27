-- ============================================================================
-- Du lieu mau phong phu cho vn_historical (UTF-8, idempotent)
-- Chay duoc nhieu lan khong bi trung lap du lieu.
-- ============================================================================

BEGIN;

-- ============================================================================
-- 1. THOI KY LICH SU
-- ============================================================================
INSERT INTO tb_thoi_ky (ten_thoi_ky, slug, nam_bat_dau, nam_ket_thuc, tom_tat, mo_ta, thu_tu_hien_thi, trang_thai)
VALUES
    (
        'Thời kỳ Hồng Bàng & Văn Lang - Âu Lạc', 'thoi-ky-hong-bang', -2879, -179,
        'Thời đại dựng nước đầu tiên với nhà nước Văn Lang của các Vua Hùng và nhà nước Âu Lạc của An Dương Vương.',
        'Đánh dấu sự hình thành bản sắc văn hóa Đông Sơn, nhà nước sơ khai và truyền thống đoàn kết trị thủy, giữ nước của người Việt cổ.',
        1, 'CONG_KHAI'
    ),
    (
        'Thời kỳ Bắc thuộc', 'thoi-ky-bac-thuoc', -179, 938,
        'Giai đoạn các triều đại phong kiến phương Bắc đô hộ và các cuộc khởi nghĩa kiên cường giành độc lập.',
        'Suốt hơn một thiên niên kỷ bị đô hộ, nhân dân Việt vẫn giữ vững ngôn ngữ, phong tục và liên tục vùng dậy qua các cuộc khởi nghĩa Hai Bà Trưng, Bà Triệu, Lý Bí, Mai Thúc Loan, Khúc Thừa Dụ và đỉnh cao là chiến thắng Bạch Đằng năm 938.',
        2, 'CONG_KHAI'
    ),
    (
        'Thời kỳ Phong kiến độc lập', 'thoi-ky-phong-kien-doc-lap', 938, 1858,
        'Kỷ nguyên tự chủ lâu dài qua các triều đại Ngô, Đinh, Tiền Lê, Lý, Trần, Hồ, Hậu Lê, Tây Sơn và Nguyễn.',
        'Giai đoạn phát triển rực rỡ của quốc gia Đại Việt trên các mặt chính trị, quân sự, luật pháp, giáo dục khoa cử, văn học nghệ thuật và mở rộng lãnh thổ.',
        3, 'CONG_KHAI'
    ),
    (
        'Thời kỳ Cận đại', 'thoi-ky-can-dai', 1858, 1945,
        'Thời kỳ kháng chiến chống thực dân Pháp, các phong trào yêu nước đầu thế kỷ XX và Cách mạng tháng Tám 1945.',
        'Chứng kiến sự chuyển mình từ các phong trào Cần Vương, Đông Du, Duy Tân sang con đường cách mạng hiện đại, kết thúc bằng Tuyên ngôn Độc lập ngày 2/9/1945.',
        4, 'CONG_KHAI'
    ),
    (
        'Thời kỳ Hiện đại', 'thoi-ky-hien-dai', 1945, NULL,
        'Thời kỳ bảo vệ độc lập, thống nhất đất nước, Đổi mới và hội nhập quốc tế.',
        'Gồm cuộc kháng chiến chống Pháp với đỉnh cao Điện Biên Phủ (1954), kháng chiến chống Mỹ thống nhất đất nước (1975) và công cuộc Đổi mới từ năm 1986.',
        5, 'CONG_KHAI'
    )
ON CONFLICT (slug) DO UPDATE SET
    ten_thoi_ky = EXCLUDED.ten_thoi_ky,
    tom_tat = EXCLUDED.tom_tat,
    mo_ta = EXCLUDED.mo_ta,
    thu_tu_hien_thi = EXCLUDED.thu_tu_hien_thi;

-- ============================================================================
-- 2. TRIEU DAI
-- ============================================================================
INSERT INTO tb_trieu_dai (
    thoi_ky_id, ten_trieu_dai, slug, kinh_do, nguoi_sang_lap,
    nam_bat_dau, nam_ket_thuc, tom_tat, mo_ta, thu_tu_hien_thi, trang_thai
)
VALUES
    (
        (SELECT id FROM tb_thoi_ky WHERE slug = 'thoi-ky-phong-kien-doc-lap'),
        'Nhà Ngô', 'nha-ngo', 'Cổ Loa', 'Ngô Quyền', 939, 965,
        'Triều đại mở đầu kỷ nguyên độc lập tự chủ lâu dài của dân tộc Việt Nam.',
        'Sau chiến thắng Bạch Đằng năm 938, Ngô Quyền xưng vương, đóng đô ở Cổ Loa và bãi bỏ chế độ Tiết độ sứ phương Bắc.',
        1, 'CONG_KHAI'
    ),
    (
        (SELECT id FROM tb_thoi_ky WHERE slug = 'thoi-ky-phong-kien-doc-lap'),
        'Nhà Đinh', 'nha-dinh', 'Hoa Lư', 'Đinh Bộ Lĩnh', 968, 980,
        'Triều đại thống nhất giang sơn sau loạn 12 sứ quân, lập nước Đại Cồ Việt.',
        'Đinh Bộ Lĩnh dẹp loạn 12 sứ quân, lên ngôi Hoàng đế năm 968, đặt quốc hiệu Đại Cồ Việt và chọn Hoa Lư làm kinh đô.',
        2, 'CONG_KHAI'
    ),
    (
        (SELECT id FROM tb_thoi_ky WHERE slug = 'thoi-ky-phong-kien-doc-lap'),
        'Nhà Tiền Lê', 'nha-tien-le', 'Hoa Lư', 'Lê Hoàn', 980, 1009,
        'Triều đại đánh tan quân Tống xâm lược lần thứ nhất năm 981 và củng cố nền tự chủ.',
        'Lê Hoàn được triều thần suy tôn lên ngôi năm 980 trước nguy cơ xâm lược của nhà Tống, tổ chức thắng lợi trận Bạch Đằng năm 981.',
        3, 'CONG_KHAI'
    ),
    (
        (SELECT id FROM tb_thoi_ky WHERE slug = 'thoi-ky-phong-kien-doc-lap'),
        'Nhà Lý', 'nha-ly', 'Thăng Long', 'Lý Công Uẩn', 1009, 1225,
        'Triều đại hưng thịnh, định đô ở Thăng Long và xây dựng nền văn hiến Đại Việt.',
        'Ban Chiếu dời đô năm 1010, lập Quốc Tử Giám, ban hành Hình thư và đánh bại quân Tống xâm lược trên phòng tuyến sông Như Nguyệt.',
        4, 'CONG_KHAI'
    ),
    (
        (SELECT id FROM tb_thoi_ky WHERE slug = 'thoi-ky-phong-kien-doc-lap'),
        'Nhà Trần', 'nha-tran', 'Thăng Long', 'Trần Thái Tông', 1225, 1400,
        'Triều đại ba lần đánh thắng quân xâm lược Nguyên - Mông với hào khí Đông A.',
        'Nhà Trần xây dựng chính quyền trung ương tập quyền vững mạnh, coi trọng nông nghiệp đê điều, giáo dục và lập kỳ tích ba lần thắng giặc Nguyên - Mông.',
        5, 'CONG_KHAI'
    ),
    (
        (SELECT id FROM tb_thoi_ky WHERE slug = 'thoi-ky-phong-kien-doc-lap'),
        'Nhà Hậu Lê', 'nha-hau-le', 'Đông Kinh (Thăng Long)', 'Lê Lợi', 1428, 1789,
        'Triều đại tồn tại lâu nhất lịch sử phong kiến Việt Nam, đạt đỉnh cao thời Lê Thánh Tông.',
        'Ra đời sau 10 năm khởi nghĩa Lam Sơn đánh đuổi quân Minh, nhà Hậu Lê ban hành Quốc triều hình luật (Luật Hồng Đức) và mở rộng giáo dục khoa cử.',
        6, 'CONG_KHAI'
    ),
    (
        (SELECT id FROM tb_thoi_ky WHERE slug = 'thoi-ky-phong-kien-doc-lap'),
        'Nhà Tây Sơn', 'nha-tay-son', 'Phú Xuân (Huế)', 'Nguyễn Huệ (Quang Trung)', 1778, 1802,
        'Triều đại thống nhất đất nước sau thời Trịnh - Nguyễn phân tranh và đại phá quân Thanh.',
        'Khởi phát từ phong trào nông dân Tây Sơn, đánh bại quân Xiêm ở Rạch Gầm - Xoài Mút (1785) và đại phá 29 vạn quân Thanh mùa xuân Kỷ Dậu (1789).',
        7, 'CONG_KHAI'
    ),
    (
        (SELECT id FROM tb_thoi_ky WHERE slug = 'thoi-ky-phong-kien-doc-lap'),
        'Nhà Nguyễn', 'nha-nguyen', 'Phú Xuân (Huế)', 'Gia Long (Nguyễn Ánh)', 1802, 1945,
        'Triều đại quân chủ cuối cùng của Việt Nam, đặt quốc hiệu Việt Nam năm 1804.',
        'Xây dựng quần thể di tích Cố đô Huế, thống nhất lãnh thổ từ ải Nam Quan đến mũi Cà Mau và để lại nhiều công trình sử học, kiến trúc giá trị.',
        8, 'CONG_KHAI'
    )
ON CONFLICT (slug) DO UPDATE SET
    ten_trieu_dai = EXCLUDED.ten_trieu_dai,
    kinh_do = EXCLUDED.kinh_do,
    tom_tat = EXCLUDED.tom_tat,
    mo_ta = EXCLUDED.mo_ta,
    thu_tu_hien_thi = EXCLUDED.thu_tu_hien_thi;

-- ============================================================================
-- 3. DIA DANH & TEN DIA DANH LICH SU
-- ============================================================================
INSERT INTO tb_dia_danh (ten_dia_danh, slug, ten_co, loai_dia_danh, tinh_thanh, dia_chi, vi_do, kinh_do, mo_ta)
VALUES
    (
        'Sông Bạch Đằng', 'song-bach-dang', 'Bạch Đằng Giang', 'CHIEN_TRUONG', 'Quảng Ninh / Hải Phòng',
        'Cửa sông Bạch Đằng, giáp ranh thị xã Quảng Yên và huyện Thủy Nguyên',
        20.916700, 106.766700,
        'Dòng sông lịch sử gắn liền với ba chiến thắng thủy chiến lẫy lừng năm 938, 981 và 1288.'
    ),
    (
        'Thành Cổ Loa', 'thanh-co-loa', 'Loa Thành / Tư Long', 'THANH_CO', 'Hà Nội',
        'Xã Cổ Loa, huyện Đông Anh, Hà Nội',
        21.113300, 105.873600,
        'Kinh đô nước Âu Lạc thời An Dương Vương với cấu trúc ba vòng thành xoáy ốc và kinh đô nhà Ngô.'
    ),
    (
        'Hoàng thành Thăng Long', 'hoang-thanh-thang-long', 'Đại La / Đông Đô / Đông Kinh', 'KINH_DO', 'Hà Nội',
        '19C Hoàng Diệu, quận Ba Đình, Hà Nội',
        21.035200, 105.840300,
        'Trung tâm quyền lực chính trị - văn hóa của Việt Nam qua các triều đại Lý, Trần, Hậu Lê; Di sản văn hóa thế giới UNESCO.'
    ),
    (
        'Cố đô Hoa Lư', 'co-do-hoa-lu', 'Hoa Lư Động', 'KINH_DO', 'Ninh Bình',
        'Xã Trường Yên, huyện Hoa Lư, Ninh Bình',
        20.285600, 105.906100,
        'Kinh đô đầu tiên của nhà nước phong kiến tập quyền Việt Nam dưới triều Đinh và Tiền Lê.'
    ),
    (
        'Phòng tuyến sông Như Nguyệt', 'song-nhu-nguyet', 'Sông Cầu', 'CHIEN_TRUONG', 'Bắc Ninh / Bắc Giang',
        'Khu vực xã Tam Đa, huyện Yên Phong, Bắc Ninh',
        21.223900, 106.038900,
        'Nơi Lý Thường Kiệt chặn đứng cuộc xâm lược của nhà Tống năm 1077 và bài thơ Nam quốc sơn hà vang vọng.'
    ),
    (
        'Ải Chi Lăng', 'ai-chi-lang', 'Quỷ Môn Quan', 'CHIEN_TRUONG', 'Lạng Sơn',
        'Xã Chi Lăng, huyện Chi Lăng, Lạng Sơn',
        21.644200, 106.565300,
        'Thung lũng núi đá hiểm trở nơi nghĩa quân Lam Sơn chém tướng Liễu Thăng năm 1427.'
    ),
    (
        'Gò Đống Đa', 'go-dong-da', 'Ngọc Hồi - Đống Đa', 'CHIEN_TRUONG', 'Hà Nội',
        'Phường Quang Trung, quận Đống Đa, Hà Nội',
        21.012400, 105.823500,
        'Di tích ghi dấu chiến thắng thần tốc đại phá quân Thanh của vua Quang Trung mùa xuân Kỷ Dậu 1789.'
    ),
    (
        'Kinh thành Huế', 'kinh-thanh-hue', 'Phú Xuân / Thuận Hóa', 'KINH_DO', 'Thừa Thiên Huế',
        'Quận Phú Xuân, thành phố Huế',
        16.469800, 107.578600,
        'Kinh đô nhà Tây Sơn và 13 đời vua nhà Nguyễn, nổi tiếng với Hoàng thành và Tử Cấm Thành.'
    ),
    (
        'Quảng trường Ba Đình', 'quang-truong-ba-dinh', 'Vườn hoa Puginier', 'DI_TICH', 'Hà Nội',
        'Đường Hùng Vương, quận Ba Đình, Hà Nội',
        21.036900, 105.834600,
        'Nơi Chủ tịch Hồ Chí Minh đọc bản Tuyên ngôn Độc lập khai sinh nước Việt Nam Dân chủ Cộng hòa ngày 2/9/1945.'
    ),
    (
        'Điện Biên Phủ', 'dien-bien-phu', 'Mường Thanh', 'CHIEN_TRUONG', 'Điện Biên',
        'Thành phố Điện Biên Phủ, tỉnh Điện Biên',
        21.386000, 103.023000,
        'Lòng chảo Mường Thanh nơi diễn ra chiến dịch Điện Biên Phủ "lừng lẫy năm châu, chấn động địa cầu" năm 1954.'
    ),
    (
        'Làng cổ Đường Lâm', 'lang-co-duong-lam', 'Đất hai vua', 'DI_TICH', 'Hà Nội',
        'Xã Đường Lâm, thị xã Sơn Tây, Hà Nội',
        21.158300, 105.462800,
        'Quê hương của hai vị anh hùng dân tộc Phùng Hưng và Ngô Quyền, còn lưu giữ nhiều kiến trúc đá ong cổ.'
    ),
    (
        'Đền Kiếp Bạc', 'den-kiep-bac', 'Vạn Kiếp', 'DI_TICH', 'Hải Dương',
        'Xã Hưng Đạo, thành phố Chí Linh, Hải Dương',
        21.150600, 106.306900,
        'Đại bản doanh của Trần Hưng Đạo trong kháng chiến chống Nguyên - Mông và là nơi thờ tự chính của ngài.'
    ),
    (
        'Bến Nhà Rồng', 'ben-nha-rong', 'Sài Gòn - Gia Định', 'BAO_TANG', 'TP. Hồ Chí Minh',
        'Số 1 Nguyễn Tất Thành, Quận 4, TP. Hồ Chí Minh',
        10.768300, 106.706800,
        'Nơi người thanh niên Nguyễn Tất Thành ra đi tìm đường cứu nước ngày 5/6/1911.'
    )
ON CONFLICT (slug) DO UPDATE SET
    ten_dia_danh = EXCLUDED.ten_dia_danh,
    ten_co = EXCLUDED.ten_co,
    loai_dia_danh = EXCLUDED.loai_dia_danh,
    tinh_thanh = EXCLUDED.tinh_thanh,
    dia_chi = EXCLUDED.dia_chi,
    mo_ta = EXCLUDED.mo_ta;

-- Lich su ten goi dia danh (tranh trung lap bang WHERE NOT EXISTS)
INSERT INTO tb_ten_dia_danh_lich_su (dia_danh_id, ten_dia_danh, nam_bat_dau, nam_ket_thuc, ghi_chu)
SELECT d.id, v.ten, v.bd, v.kt, v.gc
FROM (VALUES
    ('hoang-thanh-thang-long', 'Tống Bình', 607, 866, 'Trung tâm hành chính thời nhà Đường đô hộ.'),
    ('hoang-thanh-thang-long', 'Đại La', 866, 1010, 'Tên gọi do Cao Biền xây đắp thành trước khi nhà Lý dời đô.'),
    ('hoang-thanh-thang-long', 'Thăng Long', 1010, 1397, 'Vua Lý Thái Tổ đổi tên sau Chiếu dời đô năm 1010.'),
    ('hoang-thanh-thang-long', 'Đông Đô', 1397, 1428, 'Tên gọi thời nhà Hồ đối xứng với Tây Đô ở Thanh Hóa.'),
    ('hoang-thanh-thang-long', 'Đông Kinh', 1428, 1802, 'Tên gọi chính thức dưới triều Hậu Lê.'),
    ('hoang-thanh-thang-long', 'Hà Nội', 1831, NULL, 'Vua Minh Mạng đặt tên tỉnh Hà Nội trong cuộc cải cách hành chính năm 1831.'),
    ('kinh-thanh-hue', 'Phú Xuân', 1687, 1802, 'Phủ chúa Nguyễn và kinh đô triều Tây Sơn.'),
    ('kinh-thanh-hue', 'Kinh đô Huế', 1802, 1945, 'Kinh đô của 13 vị hoàng đế triều Nguyễn.'),
    ('ben-nha-rong', 'Sài Gòn', 1698, 1976, 'Tên gọi phổ biến gắn với vùng Gia Định - Bến Nghé xưa.'),
    ('ben-nha-rong', 'TP. Hồ Chí Minh', 1976, NULL, 'Quốc hội chính thức đổi tên sau khi thống nhất đất nước.')
) AS v(slug, ten, bd, kt, gc)
JOIN tb_dia_danh d ON d.slug = v.slug
WHERE NOT EXISTS (
    SELECT 1 FROM tb_ten_dia_danh_lich_su t
    WHERE t.dia_danh_id = d.id AND t.ten_dia_danh = v.ten
);

-- ============================================================================
-- 4. NHAN VAT LICH SU
-- ============================================================================
INSERT INTO tb_nhan_vat (
    ho_ten, slug, ten_khac, nam_sinh, nam_mat, nam_sinh_uoc_luong, nam_mat_uoc_luong,
    phan_loai, tieu_su, dong_gop, trang_thai
)
VALUES
    (
        'Hai Bà Trưng', 'hai-ba-trung', 'Trưng Trắc và Trưng Nhị', 14, 43, TRUE, FALSE,
        'VUA_CHUA',
        'Hai chị em con gái Lạc tướng huyện Mê Linh, phát động cuộc khởi nghĩa năm 40 chống nhà Đông Hán.',
        'Khởi nghĩa thắng lợi giành lại 65 thành, mở ra nền độc lập ngắn ngủi nhưng hào hùng đầu Công nguyên.',
        'CONG_KHAI'
    ),
    (
        'Ngô Quyền', 'ngo-quyen', 'Tiền Ngô Vương', 897, 944, TRUE, FALSE,
        'VUA_CHUA',
        'Anh hùng dân tộc quê ở Đường Lâm, con rể Dương Đình Nghệ, người chỉ huy trận Bạch Đằng năm 938.',
        'Đánh tan quân Nam Hán, chấm dứt hơn 1000 năm Bắc thuộc, xưng vương và lập ra nhà Ngô.',
        'CONG_KHAI'
    ),
    (
        'Đinh Bộ Lĩnh', 'dinh-bo-linh', 'Đinh Tiên Hoàng', 924, 979, FALSE, FALSE,
        'VUA_CHUA',
        'Sinh tại Hoa Lư (Ninh Bình), từ nhỏ nổi tiếng mưu lược với trò cờ lau tập trận.',
        'Dẹp yên loạn 12 sứ quân, thống nhất đất nước, lập quốc hiệu Đại Cồ Việt và lên ngôi Hoàng đế năm 968.',
        'CONG_KHAI'
    ),
    (
        'Lê Hoàn', 'le-hoan', 'Lê Đại Hành', 941, 1005, FALSE, FALSE,
        'VUA_CHUA',
        'Thập đạo tướng quân triều Đinh, được triều thần suy tôn lên ngôi Hoàng đế năm 980.',
        'Lãnh đạo quân dân Đại Cồ Việt đại phá quân Tống xâm lược năm 981 và đặt nền móng ngoại giao độc lập.',
        'CONG_KHAI'
    ),
    (
        'Lý Công Uẩn', 'ly-cong-uan', 'Lý Thái Tổ', 974, 1028, FALSE, FALSE,
        'VUA_CHUA',
        'Vị hoàng đế khai sáng triều đại nhà Lý, xuất thân từ vùng Cổ Pháp (Bắc Ninh).',
        'Ban Chiếu dời đô từ Hoa Lư ra thành Đại La và đổi tên thành Thăng Long năm 1010.',
        'CONG_KHAI'
    ),
    (
        'Lý Thường Kiệt', 'ly-thuong-kiet', 'Ngô Tuấn, Việt Quốc Công', 1019, 1105, FALSE, FALSE,
        'TUONG_LINH',
        'Danh tướng kiệt xuất triều Lý với tư duy quân sự chủ động "tiên phát chế nhân".',
        'Chỉ huy phòng tuyến sông Như Nguyệt đánh bại quân Tống (1077), gắn liền với bài thơ thần Nam quốc sơn hà.',
        'CONG_KHAI'
    ),
    (
        'Trần Thái Tông', 'tran-thai-tong', 'Trần Cảnh', 1218, 1277, FALSE, FALSE,
        'VUA_CHUA',
        'Vị hoàng đế đầu tiên của triều đại nhà Trần, lên ngôi năm 1225.',
        'Củng cố bộ máy nhà nước Đại Việt thời đầu nhà Trần và trực tiếp chỉ huy kháng chiến chống Nguyên - Mông lần thứ nhất (1258).',
        'CONG_KHAI'
    ),
    (
        'Trần Hưng Đạo', 'tran-hung-dao', 'Trần Quốc Tuấn, Hưng Đạo Đại Vương', 1228, 1300, TRUE, FALSE,
        'TUONG_LINH',
        'Quốc công Tiết chế thống lĩnh quân đội nhà Trần trong các cuộc kháng chiến chống Nguyên - Mông.',
        'Đánh bại đế quốc Nguyên - Mông qua ba lần kháng chiến, tác giả Hịch tướng sĩ và Binh thư yếu lược.',
        'CONG_KHAI'
    ),
    (
        'Lê Lợi', 'le-loi', 'Lê Thái Tổ, Bình Định Vương', 1385, 1433, FALSE, FALSE,
        'VUA_CHUA',
        'Lãnh tụ cuộc khởi nghĩa Lam Sơn (1418 - 1427) quê ở Thanh Hóa.',
        'Đánh đuổi quân Minh xâm lược sau 10 năm gian khổ, khôi phục nền độc lập và sáng lập nhà Hậu Lê.',
        'CONG_KHAI'
    ),
    (
        'Nguyễn Trãi', 'nguyen-trai', 'Ức Trai', 1380, 1442, FALSE, FALSE,
        'DANH_NHAN_VAN_HOA',
        'Khai quốc công thần nhà Hậu Lê, nhà tư tưởng, nhà văn, nhà ngoại giao lỗi lạc, Danh nhân văn hóa thế giới.',
        'Soạn thảo Bình Ngô đại cáo, đóng vai trò quân sư chủ chốt giúp Lê Lợi thắng quân Minh bằng chiến lược "tâm công".',
        'CONG_KHAI'
    ),
    (
        'Quang Trung', 'quang-trung', 'Nguyễn Huệ, Bắc Bình Vương', 1753, 1792, FALSE, FALSE,
        'VUA_CHUA',
        'Nhà quân sự thiên tài của phong trào Tây Sơn, chưa từng nếm mùi thất bại trên chiến trường.',
        'Đại phá quân Xiêm (1785), đại phá 29 vạn quân Thanh (1789), đề cao chữ Nôm và cải cách giáo dục - kinh tế.',
        'CONG_KHAI'
    ),
    (
        'Hồ Chí Minh', 'ho-chi-minh', 'Nguyễn Ái Quốc, Nguyễn Tất Thành', 1890, 1969, FALSE, FALSE,
        'NHA_CACH_MANG',
        'Lãnh tụ kiệt xuất của cách mạng Việt Nam, Danh nhân văn hóa thế giới.',
        'Tìm ra con đường cứu nước, sáng lập Đảng Cộng sản Việt Nam, đọc Tuyên ngôn Độc lập khai sinh nước Việt Nam Dân chủ Cộng hòa năm 1945.',
        'CONG_KHAI'
    ),
    (
        'Võ Nguyên Giáp', 'vo-nguyen-giap', 'Đại tướng Văn', 1911, 2013, FALSE, FALSE,
        'TUONG_LINH',
        'Đại tướng đầu tiên, Tổng tư lệnh Quân đội nhân dân Việt Nam.',
        'Chỉ huy chiến dịch Điện Biên Phủ (1954) và nhiều chiến dịch lịch sử trong hai cuộc kháng chiến giành độc lập, thống nhất.',
        'CONG_KHAI'
    )
ON CONFLICT (slug) DO UPDATE SET
    ho_ten = EXCLUDED.ho_ten,
    ten_khac = EXCLUDED.ten_khac,
    phan_loai = EXCLUDED.phan_loai,
    tieu_su = EXCLUDED.tieu_su,
    dong_gop = EXCLUDED.dong_gop;

-- ============================================================================
-- 5. SU KIEN LICH SU & CHI TIET TRAN DANH
-- ============================================================================
INSERT INTO tb_su_kien (
    thoi_ky_id, trieu_dai_id, ten_su_kien, slug, loai_su_kien,
    nam_bat_dau, thang_bat_dau, ngay_bat_dau, nam_ket_thuc, thang_ket_thuc, ngay_ket_thuc,
    moc_thoi_gian_uoc_luong, tom_tat, noi_dung, y_nghia_lich_su, trang_thai, thu_tu_hien_thi
)
VALUES
    (
        (SELECT id FROM tb_thoi_ky WHERE slug = 'thoi-ky-bac-thuoc'),
        NULL,
        'Khởi nghĩa Hai Bà Trưng', 'khoi-nghia-hai-ba-trung', 'KHOI_NGHIA',
        40, 3, NULL, 43, NULL, NULL,
        TRUE,
        'Hai Bà Trưng phất cờ khởi nghĩa tại Mê Linh, giành lại 65 thành từ ách đô hộ nhà Đông Hán.',
        'Mùa xuân năm 40, trước chính sách bóc lột tàn bạo của Thái thú Tô Định, Trưng Trắc và Trưng Nhị tập hợp nhân dân các quận Giao Chỉ, Cửu Chân, Nhật Nam vùng dậy. Quân khởi nghĩa nhanh chóng chiếm Luy Lâu và giải phóng 65 thành.',
        'Khẳng định ý chí bất khuất, tinh thần tự chủ và vai trò lãnh đạo của phụ nữ Việt Nam ngay từ đầu Công nguyên.',
        'CONG_KHAI', 1
    ),
    (
        (SELECT id FROM tb_thoi_ky WHERE slug = 'thoi-ky-bac-thuoc'),
        NULL,
        'Chiến thắng Bạch Đằng năm 938', 'chien-thang-bach-dang-938', 'TRAN_DANH',
        938, NULL, NULL, NULL, NULL, NULL,
        FALSE,
        'Ngô Quyền lợi dụng thủy triều và trận địa cọc gỗ bịt sắt nhọn đánh tan thủy quân Nam Hán.',
        'Khi biết Hoằng Tháo dẫn thủy quân Nam Hán sang xâm lược, Ngô Quyền huy động quân dân cắm hàng nghìn cọc gỗ đầu bịt sắt nhọn dưới lòng sông Bạch Đằng. Lúc nước triều lên, quân ta nhử địch vượt bãi cọc; khi nước rút mạnh, quân ta phản công dồn địch va vào cọc vỡ tan.',
        'Chấm dứt vĩnh viễn thời kỳ Bắc thuộc kéo dài hơn một nghìn năm, mở ra kỷ nguyên độc lập tự chủ lâu dài.',
        'CONG_KHAI', 2
    ),
    (
        (SELECT id FROM tb_thoi_ky WHERE slug = 'thoi-ky-phong-kien-doc-lap'),
        (SELECT id FROM tb_trieu_dai WHERE slug = 'nha-dinh'),
        'Dẹp loạn 12 sứ quân, lập nước Đại Cồ Việt', 'dep-loan-12-su-quan-968', 'CHINH_TRI',
        968, NULL, NULL, NULL, NULL, NULL,
        FALSE,
        'Đinh Bộ Lĩnh thống nhất các thế lực cát cứ, lên ngôi Hoàng đế và đặt quốc hiệu Đại Cồ Việt.',
        'Sau khi nhà Ngô suy yếu, đất nước rơi vào tình trạng chia cắt bởi 12 sứ quân. Bằng tài quân sự và ngoại giao khéo léo, Đinh Bộ Lĩnh lần lượt thu phục các sứ quân, thống nhất giang sơn và đóng đô tại Hoa Lư.',
        'Thiết lập nhà nước phong kiến tập quyền đầu tiên của dân tộc Việt Nam.',
        'CONG_KHAI', 3
    ),
    (
        (SELECT id FROM tb_thoi_ky WHERE slug = 'thoi-ky-phong-kien-doc-lap'),
        (SELECT id FROM tb_trieu_dai WHERE slug = 'nha-tien-le'),
        'Chiến thắng Bạch Đằng năm 981', 'chien-thang-bach-dang-981', 'TRAN_DANH',
        981, 4, NULL, NULL, NULL, NULL,
        FALSE,
        'Lê Hoàn tiếp nối nghệ thuật thủy chiến, đánh tan cuộc xâm lược lần thứ nhất của nhà Tống.',
        'Năm 981, nhà Tống cử Hầu Nhân Bảo, Lưu Trừng tiến đánh Đại Cồ Việt bằng cả đường thủy và đường bộ. Lê Hoàn chủ động bố trí trận địa tại vùng sông Bạch Đằng, phá tan thủy quân địch và chém chết Hầu Nhân Bảo.',
        'Giữ vững nền độc lập non trẻ và nâng cao vị thế quốc gia Đại Cồ Việt trước phương Bắc.',
        'CONG_KHAI', 4
    ),
    (
        (SELECT id FROM tb_thoi_ky WHERE slug = 'thoi-ky-phong-kien-doc-lap'),
        (SELECT id FROM tb_trieu_dai WHERE slug = 'nha-ly'),
        'Ban Chiếu dời đô ra Thăng Long', 'chieu-doi-do-thang-long-1010', 'CHINH_TRI',
        1010, NULL, NULL, NULL, NULL, NULL,
        FALSE,
        'Vua Lý Thái Tổ quyết định dời kinh đô từ Hoa Lư ra thành Đại La và đặt tên là Thăng Long.',
        'Nhận thấy Hoa Lư chật hẹp, khó phát triển lâu dài, vua Lý Thái Tổ ban Chiếu dời đô nổi tiếng ca ngợi vùng đất Đại La "ở giữa khu vực trời đất, được thế rồng cuộn hổ ngồi". Mùa thu năm 1010, thuyền rồng cập bến Đại La, đổi tên thành Thăng Long.',
        'Đặt nền móng cho trung tâm chính trị, kinh tế và văn hóa lâu dài của đất nước suốt hơn một nghìn năm.',
        'CONG_KHAI', 5
    ),
    (
        (SELECT id FROM tb_thoi_ky WHERE slug = 'thoi-ky-phong-kien-doc-lap'),
        (SELECT id FROM tb_trieu_dai WHERE slug = 'nha-ly'),
        'Chiến thắng trên phòng tuyến sông Như Nguyệt', 'chien-thang-song-nhu-nguyet-1077', 'TRAN_DANH',
        1077, 1, NULL, 1077, 3, NULL,
        FALSE,
        'Lý Thường Kiệt đập tan cuộc xâm lược của 30 vạn quân Tống bằng chiến lược phòng ngự - phản công sắc bén.',
        'Sau đòn đánh phủ đầu vào đất Tống, Lý Thường Kiệt xây dựng phòng tuyến vững chắc dọc bờ nam sông Như Nguyệt. Khi quân Tống sa lầy, ông tổ chức tập kích ban đêm và chủ động đề nghị giảng hòa để kết thúc chiến tranh.',
        'Bảo toàn trọn vẹn lãnh thổ Đại Việt; bản tuyên ngôn độc lập đầu tiên Nam quốc sơn hà ra đời từ trận chiến này.',
        'CONG_KHAI', 6
    ),
    (
        (SELECT id FROM tb_thoi_ky WHERE slug = 'thoi-ky-phong-kien-doc-lap'),
        (SELECT id FROM tb_trieu_dai WHERE slug = 'nha-tran'),
        'Chiến thắng Bạch Đằng năm 1288', 'chien-thang-bach-dang-1288', 'TRAN_DANH',
        1288, 4, 9, NULL, NULL, NULL,
        FALSE,
        'Quân dân nhà Trần dưới sự chỉ huy của Trần Hưng Đạo tiêu diệt đoàn thuyền lương và thủy quân Nguyên - Mông.',
        'Lợi dụng quy luật thủy triều sông Bạch Đằng và bài học từ năm 938, Trần Hưng Đạo bố trí bãi cọc ngầm và lực lượng mai phục hai bên bờ. Quân ta nhử hạm đội Ô Mã Nhi lọt vào trận địa khi nước rút, bắt sống tướng giặc và thiêu hủy hàng trăm chiến thuyền.',
        'Đánh bại hoàn toàn cuộc xâm lược lần thứ ba của đế quốc Nguyên - Mông hùng mạnh nhất thế giới đương thời.',
        'CONG_KHAI', 7
    ),
    (
        (SELECT id FROM tb_thoi_ky WHERE slug = 'thoi-ky-phong-kien-doc-lap'),
        (SELECT id FROM tb_trieu_dai WHERE slug = 'nha-hau-le'),
        'Chiến thắng Chi Lăng - Xương Giang', 'chien-thang-chi-lang-1427', 'TRAN_DANH',
        1427, 10, 8, 1427, 11, 3,
        FALSE,
        'Nghĩa quân Lam Sơn tiêu diệt viện binh nhà Minh do Liễu Thăng chỉ huy, buộc Vương Thông đầu hàng.',
        'Tháng 10/1427, Liễu Thăng dẫn 10 vạn viện binh nhà Minh tiến vào ải Chi Lăng. Nghĩa quân Lam Sơn giả thua nhử địch vào thung lũng hẹp, phục kích chém đầu Liễu Thăng và tiếp tục tiêu diệt toàn bộ đạo viện binh tại Xương Giang.',
        'Kết thúc 20 năm đô hộ của nhà Minh, khai sinh thời đại độc lập thái bình dưới triều Hậu Lê; Nguyễn Trãi soạn Bình Ngô đại cáo.',
        'CONG_KHAI', 8
    ),
    (
        (SELECT id FROM tb_thoi_ky WHERE slug = 'thoi-ky-phong-kien-doc-lap'),
        (SELECT id FROM tb_trieu_dai WHERE slug = 'nha-tay-son'),
        'Chiến thắng Ngọc Hồi - Đống Đa', 'chien-thang-ngoc-hoi-dong-da-1789', 'TRAN_DANH',
        1789, 1, 30, NULL, NULL, NULL,
        FALSE,
        'Vua Quang Trung chỉ huy cuộc hành quân thần tốc đại phá 29 vạn quân Thanh vào mùng 5 Tết Kỷ Dậu.',
        'Chỉ trong vòng chưa đầy một tháng kể từ khi xuất quân từ Phú Xuân, hoàng đế Quang Trung bất ngờ tổng tấn công đúng dịp Tết Kỷ Dậu, hạ đồn Hà Hồi, công phá đồn Ngọc Hồi và đồn Khương Thượng, khiến Tôn Sĩ Nghị hoảng loạn bỏ chạy qua sông Nhị Hà.',
        'Bảo vệ vững chắc độc lập dân tộc và tạo nên bản anh hùng ca quân sự thần tốc hiếm có trong lịch sử thế giới.',
        'CONG_KHAI', 9
    ),
    (
        (SELECT id FROM tb_thoi_ky WHERE slug = 'thoi-ky-can-dai'),
        NULL,
        'Nguyễn Tất Thành ra đi tìm đường cứu nước', 'ra-di-tim-duong-cuu-nuoc-1911', 'CHINH_TRI',
        1911, 6, 5, NULL, NULL, NULL,
        FALSE,
        'Tại Bến Nhà Rồng, người thanh niên Nguyễn Tất Thành lên tàu Amiral Latouche-Tréville bắt đầu hành trình 30 năm tìm đường cứu nước.',
        'Không đi theo lối mòn của các bậc tiền bối sang phương Đông hay cải lương trong nước, Nguyễn Tất Thành quyết định sang phương Tây để tìm hiểu tận gốc nền văn minh và nguồn lực giải phóng dân tộc.',
        'Bước ngoặt mở đầu hành trình tìm thấy con đường cách mạng giải phóng dân tộc Việt Nam.',
        'CONG_KHAI', 10
    ),
    (
        (SELECT id FROM tb_thoi_ky WHERE slug = 'thoi-ky-can-dai'),
        NULL,
        'Tuyên ngôn Độc lập tại Quảng trường Ba Đình', 'tuyen-ngon-doc-lap-1945', 'CHINH_TRI',
        1945, 9, 2, NULL, NULL, NULL,
        FALSE,
        'Chủ tịch Hồ Chí Minh đọc bản Tuyên ngôn Độc lập, khai sinh nước Việt Nam Dân chủ Cộng hòa.',
        'Trước hàng chục vạn đồng bào tụ hội tại Quảng trường Ba Đình lịch sử sau thắng lợi của Cách mạng tháng Tám, Chủ tịch Hồ Chí Minh trịnh trọng tuyên bố trước quốc dân và thế giới rằng Việt Nam là một nước tự do, độc lập.',
        'Chấm dứt ách thống trị thực dân - phong kiến, mở ra kỷ nguyên độc lập, tự do của dân tộc Việt Nam.',
        'CONG_KHAI', 11
    ),
    (
        (SELECT id FROM tb_thoi_ky WHERE slug = 'thoi-ky-hien-dai'),
        NULL,
        'Chiến thắng Điện Biên Phủ', 'chien-thang-dien-bien-phu-1954', 'TRAN_DANH',
        1954, 3, 13, 1954, 5, 7,
        FALSE,
        'Quân đội nhân dân Việt Nam đánh sụp tập đoàn cứ điểm mạnh nhất của Pháp tại Đông Dương sau 56 ngày đêm.',
        'Dưới sự chỉ huy của Đại tướng Võ Nguyên Giáp với phương châm chuyển từ "đánh nhanh giải quyết nhanh" sang "đánh chắc tiến chắc", quân và dân ta đã đào hàng trăm km giao thông hào, siết chặt vòng vây và bắt sống tướng De Castries ngày 7/5/1954.',
        'Dẫn đến việc ký kết Hiệp định Genève, kết thúc cuộc kháng chiến chống thực dân Pháp và cổ vũ mạnh mẽ phong trào giải phóng dân tộc trên toàn thế giới.',
        'CONG_KHAI', 12
    )
ON CONFLICT (slug) DO UPDATE SET
    thoi_ky_id = EXCLUDED.thoi_ky_id,
    trieu_dai_id = EXCLUDED.trieu_dai_id,
    ten_su_kien = EXCLUDED.ten_su_kien,
    loai_su_kien = EXCLUDED.loai_su_kien,
    tom_tat = EXCLUDED.tom_tat,
    noi_dung = EXCLUDED.noi_dung,
    y_nghia_lich_su = EXCLUDED.y_nghia_lich_su,
    thu_tu_hien_thi = EXCLUDED.thu_tu_hien_thi;

INSERT INTO tb_chi_tiet_tran_danh (
    su_kien_id, phe_ta, phe_dich, luc_luong_ta, luc_luong_dich, ket_qua, chien_thuat, dien_bien
)
VALUES
    (
        (SELECT id FROM tb_su_kien WHERE slug = 'chien-thang-bach-dang-938'),
        'Quân dân Việt (Ngô Quyền)', 'Quân Nam Hán (Lưu Hoằng Tháo)',
        'Quân chủ lực của Ngô Quyền kết hợp dân binh vùng cửa biển Bạch Đằng.',
        'Thủy quân Nam Hán do Lưu Hoằng Tháo chỉ huy, có vua Nam Hán Lưu Cung yểm trợ ở biên giới.',
        'THANG_LOI',
        'Nhử địch vào trận địa cọc gỗ ngầm bịt sắt nhọn khi thủy triều lên, tổng phản công khi thủy triều rút.',
        'Thuyền nhẹ của ta ra khiêu chiến rồi giả thua chạy sâu vào sông lúc triều cường; khi nước rút, cọc nhọn đâm thủng thuyền giặc, quân ta đồng loạt đánh úp khiến Lưu Hoằng Tháo tử trận.'
    ),
    (
        (SELECT id FROM tb_su_kien WHERE slug = 'chien-thang-bach-dang-981'),
        'Quân dân Đại Cồ Việt (Lê Hoàn)', 'Quân nhà Tống (Hầu Nhân Bảo)',
        'Thủy bộ quân Đại Cồ Việt do Hoàng đế Lê Đại Hành trực tiếp thống lĩnh.',
        'Đạo quân thủy bộ nhà Tống chia nhiều mũi tiến công Đại Cồ Việt.',
        'THANG_LOI',
        'Kết hợp phòng ngự đường bộ với trận địa cọc gỗ thủy chiến trên sông Bạch Đằng.',
        'Lê Hoàn chặn mũi tiến công đường bộ rồi dồn lực bẻ gãy hạm đội Tống tại Bạch Đằng, tiêu diệt chủ tướng Hầu Nhân Bảo.'
    ),
    (
        (SELECT id FROM tb_su_kien WHERE slug = 'chien-thang-song-nhu-nguyet-1077'),
        'Quân dân Đại Việt (Lý Thường Kiệt)', 'Quân nhà Tống (Quách Quỳ, Triệu Tiết)',
        'Quân chủ lực triều Lý và dân binh dọc sông Cầu (Như Nguyệt).',
        'Khoảng 10 vạn chiến binh cùng 20 vạn dân phu vận lương.',
        'THANG_LOI',
        'Tiên phát chế nhân trước đó, sau rút về lập phòng tuyến sông Như Nguyệt kết hợp tập kích ban đêm và đấu tranh tâm lý.',
        'Quân Tống hai lần vượt sông đều bị đánh bật; đêm đông 1077 bài thơ Nam quốc sơn hà vang lên khích lệ sĩ khí, sau đó quân ta mở cuộc phản công thắng lợi rồi chủ động giảng hòa.'
    ),
    (
        (SELECT id FROM tb_su_kien WHERE slug = 'chien-thang-bach-dang-1288'),
        'Quân dân Đại Việt (Nhà Trần)', 'Quân Nguyên - Mông (Ô Mã Nhi)',
        'Quân đội nhà Trần do Quốc công Tiết chế Trần Hưng Đạo chỉ huy dưới sự đốc chiến của Thượng hoàng Trần Thánh Tông và vua Trần Nhân Tông.',
        'Hạm đội thủy quân Nguyên - Mông rút lui về nước do Ô Mã Nhi và Phàn Tiếp chỉ huy.',
        'THANG_LOI',
        'Bố trí trận địa cọc gỗ ngầm kết hợp mai phục hai bên bờ sông và khóa chặt đường rút ra biển.',
        'Quân ta đánh chặn trên bộ ép đoàn thuyền Ô Mã Nhi đi vào đúng luồng cọc Bạch Đằng lúc triều rút, bắt sống Ô Mã Nhi và Phàn Tiếp.'
    ),
    (
        (SELECT id FROM tb_su_kien WHERE slug = 'chien-thang-chi-lang-1427'),
        'Nghĩa quân Lam Sơn (Lê Lợi, Nguyễn Trãi)', 'Viện binh nhà Minh (Liễu Thăng, Lương Minh)',
        'Lực lượng tinh nhuệ Lam Sơn phục kích tại Chi Lăng - Cần Trạm - Xương Giang.',
        'Khoảng 10 vạn viện binh nhà Minh tiến sang giải vây thành Đông Quan.',
        'THANG_LOI',
        'Đánh điểm diệt viện, nhử địch vào địa hình hiểm trở rồi chia cắt tiêu diệt từng đạo quân.',
        'Liễu Thăng bị chém ở sườn núi Mã Yên ngày 10/10/1427; tàn quân tiếp tục bị bao vây tiêu diệt hoàn toàn tại Xương Giang.'
    ),
    (
        (SELECT id FROM tb_su_kien WHERE slug = 'chien-thang-ngoc-hoi-dong-da-1789'),
        'Quân Tây Sơn (Hoàng đế Quang Trung)', 'Quân nhà Thanh (Tôn Sĩ Nghị)',
        'Khoảng 10 vạn quân Tây Sơn chia thành 5 đạo tiến đánh thần tốc.',
        'Khoảng 29 vạn quân Thanh chiếm đóng Thăng Long và các đồn cửa ngõ phía Nam.',
        'THANG_LOI',
        'Hành quân thần tốc, đánh bất ngờ đúng dịp Tết, dùng mộc rơm tẩm nước chống hỏa lực địch.',
        'Đêm mùng 3 Tết hạ đồn Hà Hồi; rạng sáng mùng 5 Tết đại phá đồn Ngọc Hồi và Khương Thượng (Đống Đa), trưa mùng 5 Quang Trung tiến vào Thăng Long.'
    ),
    (
        (SELECT id FROM tb_su_kien WHERE slug = 'chien-thang-dien-bien-phu-1954'),
        'Quân đội nhân dân Việt Nam (Võ Nguyên Giáp)', 'Quân đội Liên hiệp Pháp (Christian de Castries)',
        'Các đại đoàn chủ lực (308, 312, 316, 304, 351) cùng hàng chục vạn dân công hỏa tuyến.',
        'Tập đoàn cứ điểm 49 cứ điểm chia 3 phân khu với hơn 16.000 quân tinh nhuệ và không quân yểm trợ.',
        'THANG_LOI',
        'Chuyển từ "đánh nhanh giải quyết nhanh" sang "đánh chắc tiến chắc", đào giao thông hào vây lấn và cắt cầu hàng không.',
        'Trải qua 3 đợt tiến công trong 56 ngày đêm (13/3 - 7/5/1954), quân ta lần lượt tiêu diệt Him Lam, Độc Lập, đồi A1 và bắt sống toàn bộ Bộ chỉ huy Pháp.'
    )
ON CONFLICT (su_kien_id) DO UPDATE SET
    phe_ta = EXCLUDED.phe_ta,
    phe_dich = EXCLUDED.phe_dich,
    luc_luong_ta = EXCLUDED.luc_luong_ta,
    luc_luong_dich = EXCLUDED.luc_luong_dich,
    ket_qua = EXCLUDED.ket_qua,
    chien_thuat = EXCLUDED.chien_thuat,
    dien_bien = EXCLUDED.dien_bien;

-- ============================================================================
-- 6. LIEN KET NHIEU - NHIEU
-- ============================================================================

-- 6.1. Su kien - Nhan vat
INSERT INTO tb_su_kien_nhan_vat (su_kien_id, nhan_vat_id, vai_tro, phe_tham_chien)
SELECT sk.id, nv.id, v.vai_tro, v.phe
FROM (VALUES
    ('khoi-nghia-hai-ba-trung', 'hai-ba-trung', 'Thủ lĩnh tối cao', 'PHE_TA'),
    ('chien-thang-bach-dang-938', 'ngo-quyen', 'Tổng chỉ huy', 'PHE_TA'),
    ('dep-loan-12-su-quan-968', 'dinh-bo-linh', 'Hoàng đế sáng lập', 'PHE_TA'),
    ('chien-thang-bach-dang-981', 'le-hoan', 'Tổng chỉ huy tối cao', 'PHE_TA'),
    ('chieu-doi-do-thang-long-1010', 'ly-cong-uan', 'Người ban chiếu', 'PHE_TA'),
    ('chien-thang-song-nhu-nguyet-1077', 'ly-thuong-kiet', 'Tổng chỉ huy', 'PHE_TA'),
    ('chien-thang-bach-dang-1288', 'tran-hung-dao', 'Quốc công Tiết chế', 'PHE_TA'),
    ('chien-thang-chi-lang-1427', 'le-loi', 'Bình Định Vương', 'PHE_TA'),
    ('chien-thang-chi-lang-1427', 'nguyen-trai', 'Quân sư, soạn Bình Ngô đại cáo', 'PHE_TA'),
    ('chien-thang-ngoc-hoi-dong-da-1789', 'quang-trung', 'Hoàng đế tổng chỉ huy', 'PHE_TA'),
    ('ra-di-tim-duong-cuu-nuoc-1911', 'ho-chi-minh', 'Người khởi hành tìm đường cứu nước', 'PHE_TA'),
    ('tuyen-ngon-doc-lap-1945', 'ho-chi-minh', 'Người đọc Tuyên ngôn Độc lập', 'PHE_TA'),
    ('chien-thang-dien-bien-phu-1954', 'vo-nguyen-giap', 'Tổng tư lệnh, Chỉ huy trưởng chiến dịch', 'PHE_TA'),
    ('chien-thang-dien-bien-phu-1954', 'ho-chi-minh', 'Lãnh tụ tối cao chỉ đạo chiến lược', 'PHE_TA')
) AS v(sk_slug, nv_slug, vai_tro, phe)
JOIN tb_su_kien sk ON sk.slug = v.sk_slug
JOIN tb_nhan_vat nv ON nv.slug = v.nv_slug
ON CONFLICT (su_kien_id, nhan_vat_id) DO UPDATE SET
    vai_tro = EXCLUDED.vai_tro,
    phe_tham_chien = EXCLUDED.phe_tham_chien;

-- 6.2. Su kien - Dia danh
INSERT INTO tb_su_kien_dia_danh (su_kien_id, dia_danh_id, vai_tro_dia_diem)
SELECT sk.id, dd.id, v.vai_tro
FROM (VALUES
    ('chien-thang-bach-dang-938', 'song-bach-dang', 'Chiến trường chính'),
    ('dep-loan-12-su-quan-968', 'co-do-hoa-lu', 'Kinh đô nhà Đinh'),
    ('chien-thang-bach-dang-981', 'song-bach-dang', 'Chiến trường chính'),
    ('chieu-doi-do-thang-long-1010', 'hoang-thanh-thang-long', 'Kinh đô mới'),
    ('chieu-doi-do-thang-long-1010', 'co-do-hoa-lu', 'Kinh đô cũ'),
    ('chien-thang-song-nhu-nguyet-1077', 'song-nhu-nguyet', 'Phòng tuyến quyết chiến'),
    ('chien-thang-bach-dang-1288', 'song-bach-dang', 'Chiến trường chính'),
    ('chien-thang-bach-dang-1288', 'den-kiep-bac', 'Đại bản doanh Vạn Kiếp'),
    ('chien-thang-chi-lang-1427', 'ai-chi-lang', 'Trận địa phục kích'),
    ('chien-thang-ngoc-hoi-dong-da-1789', 'go-dong-da', 'Chiến trường quyết chiến'),
    ('chien-thang-ngoc-hoi-dong-da-1789', 'hoang-thanh-thang-long', 'Mục tiêu giải phóng'),
    ('ra-di-tim-duong-cuu-nuoc-1911', 'ben-nha-rong', 'Nơi khởi hành'),
    ('tuyen-ngon-doc-lap-1945', 'quang-truong-ba-dinh', 'Nơi tuyên đọc Độc lập'),
    ('chien-thang-dien-bien-phu-1954', 'dien-bien-phu', 'Tập đoàn cứ điểm quyết chiến')
) AS v(sk_slug, dd_slug, vai_tro)
JOIN tb_su_kien sk ON sk.slug = v.sk_slug
JOIN tb_dia_danh dd ON dd.slug = v.dd_slug
ON CONFLICT (su_kien_id, dia_danh_id) DO UPDATE SET
    vai_tro_dia_diem = EXCLUDED.vai_tro_dia_diem;

-- 6.3. Nhan vat - Dia danh
INSERT INTO tb_nhan_vat_dia_danh (nhan_vat_id, dia_danh_id, loai_lien_ket, ghi_chu)
SELECT nv.id, dd.id, v.loai, v.gc
FROM (VALUES
    ('ngo-quyen', 'lang-co-duong-lam', 'QUE_QUAN', 'Sinh trưởng tại làng Đường Lâm.'),
    ('ngo-quyen', 'thanh-co-loa', 'NOI_HOAT_DONG', 'Đóng đô khi xưng vương năm 939.'),
    ('dinh-bo-linh', 'co-do-hoa-lu', 'NOI_HOAT_DONG', 'Kinh đô triều Đinh do ngài xây dựng.'),
    ('le-hoan', 'co-do-hoa-lu', 'NOI_HOAT_DONG', 'Kinh đô triều Tiền Lê.'),
    ('ly-cong-uan', 'hoang-thanh-thang-long', 'NOI_HOAT_DONG', 'Người dời đô và đặt tên Thăng Long.'),
    ('ly-thuong-kiet', 'song-nhu-nguyet', 'NOI_HOAT_DONG', 'Tổng chỉ huy phòng tuyến chống Tống.'),
    ('tran-hung-dao', 'den-kiep-bac', 'NOI_THO_TU', 'Đại bản doanh Vạn Kiếp và đền thờ chính của Hưng Đạo Đại Vương.'),
    ('tran-hung-dao', 'song-bach-dang', 'NOI_HOAT_DONG', 'Nơi lập đại công trận Bạch Đằng 1288.'),
    ('quang-trung', 'kinh-thanh-hue', 'NOI_HOAT_DONG', 'Kinh đô Phú Xuân của vua Quang Trung.'),
    ('quang-trung', 'go-dong-da', 'NOI_HOAT_DONG', 'Chiến thắng Ngọc Hồi - Đống Đa mùa xuân 1789.'),
    ('ho-chi-minh', 'ben-nha-rong', 'NOI_HOAT_DONG', 'Nơi ra đi tìm đường cứu nước ngày 5/6/1911.'),
    ('ho-chi-minh', 'quang-truong-ba-dinh', 'NOI_HOAT_DONG', 'Nơi đọc Tuyên ngôn Độc lập 2/9/1945.'),
    ('vo-nguyen-giap', 'dien-bien-phu', 'NOI_HOAT_DONG', 'Chỉ huy trưởng chiến dịch Điện Biên Phủ 1954.')
) AS v(nv_slug, dd_slug, loai, gc)
JOIN tb_nhan_vat nv ON nv.slug = v.nv_slug
JOIN tb_dia_danh dd ON dd.slug = v.dd_slug
ON CONFLICT (nhan_vat_id, dia_danh_id, loai_lien_ket) DO UPDATE SET
    ghi_chu = EXCLUDED.ghi_chu;

-- 6.4. Nhan vat - Trieu dai (kiem tra WHERE NOT EXISTS vi dung surrogate id)
INSERT INTO tb_nhan_vat_trieu_dai (nhan_vat_id, trieu_dai_id, chuc_danh, nam_bat_dau, nam_ket_thuc, ghi_chu)
SELECT nv.id, td.id, v.chuc, v.bd, v.kt, v.gc
FROM (VALUES
    ('ngo-quyen', 'nha-ngo', 'Vua (Tiền Ngô Vương)', 939, 944, 'Người sáng lập nhà Ngô.'),
    ('dinh-bo-linh', 'nha-dinh', 'Hoàng đế (Đinh Tiên Hoàng)', 968, 979, 'Người sáng lập nhà Đinh.'),
    ('le-hoan', 'nha-dinh', 'Thập đạo tướng quân', 971, 980, 'Tổng chỉ huy quân đội triều Đinh.'),
    ('le-hoan', 'nha-tien-le', 'Hoàng đế (Lê Đại Hành)', 980, 1005, 'Người sáng lập nhà Tiền Lê.'),
    ('ly-cong-uan', 'nha-ly', 'Hoàng đế (Lý Thái Tổ)', 1009, 1028, 'Người sáng lập nhà Lý.'),
    ('ly-thuong-kiet', 'nha-ly', 'Thái úy', 1072, 1105, 'Tổng chỉ huy quân đội qua 3 đời vua Lý.'),
    ('tran-thai-tong', 'nha-tran', 'Hoàng đế', 1225, 1258, 'Hoàng đế đầu tiên của nhà Trần.'),
    ('tran-hung-dao', 'nha-tran', 'Quốc công Tiết chế', 1283, 1300, 'Thống lĩnh toàn quân trong kháng chiến chống Nguyên - Mông.'),
    ('le-loi', 'nha-hau-le', 'Hoàng đế (Lê Thái Tổ)', 1428, 1433, 'Người sáng lập nhà Hậu Lê.'),
    ('nguyen-trai', 'nha-hau-le', 'Nhập nội Hành khiển', 1428, 1439, 'Đại thần khai quốc nhà Hậu Lê.'),
    ('quang-trung', 'nha-tay-son', 'Hoàng đế Quang Trung', 1788, 1792, 'Vị vua kiệt xuất triều Tây Sơn.')
) AS v(nv_slug, td_slug, chuc, bd, kt, gc)
JOIN tb_nhan_vat nv ON nv.slug = v.nv_slug
JOIN tb_trieu_dai td ON td.slug = v.td_slug
WHERE NOT EXISTS (
    SELECT 1 FROM tb_nhan_vat_trieu_dai t
    WHERE t.nhan_vat_id = nv.id AND t.trieu_dai_id = td.id AND t.chuc_danh = v.chuc
);

-- 6.5. Quan he giua cac nhan vat
INSERT INTO tb_quan_he_nhan_vat (nhan_vat_goc_id, nhan_vat_lien_quan_id, loai_quan_he, mo_ta)
SELECT g.id, l.id, v.loai, v.mo_ta
FROM (VALUES
    ('dinh-bo-linh', 'le-hoan', 'VUA_TOI', 'Lê Hoàn là Thập đạo tướng quân phụng sự triều Đinh Tiên Hoàng.'),
    ('tran-thai-tong', 'tran-hung-dao', 'HO_HANG', 'Trần Hưng Đạo là cháu gọi Trần Thái Tông bằng chú ruột.'),
    ('le-loi', 'nguyen-trai', 'VUA_TOI', 'Nguyễn Trãi là quân sư trụ cột của Lê Lợi trong khởi nghĩa Lam Sơn.'),
    ('ho-chi-minh', 'vo-nguyen-giap', 'DONG_CHI', 'Sát cánh lãnh đạo cách mạng và kháng chiến giành độc lập, thống nhất.')
) AS v(goc_slug, lq_slug, loai, mo_ta)
JOIN tb_nhan_vat g ON g.slug = v.goc_slug
JOIN tb_nhan_vat l ON l.slug = v.lq_slug
ON CONFLICT (nhan_vat_goc_id, nhan_vat_lien_quan_id, loai_quan_he) DO NOTHING;

-- ============================================================================
-- 7. CHU DE & LIEN KET
-- ============================================================================
INSERT INTO tb_chu_de (ten_chu_de, slug, mo_ta, mau_hien_thi)
VALUES
    ('Chống ngoại xâm', 'chong-ngoai-xam', 'Các cuộc kháng chiến bảo vệ độc lập dân tộc', '#B91C1C'),
    ('Xây dựng đất nước', 'xay-dung-dat-nuoc', 'Các sự kiện lập quốc, định đô và phát triển văn hóa', '#1D4ED8'),
    ('Quân sự & Thủy chiến', 'quan-su-thuy-chien', 'Nghệ thuật quân sự, chiến thuật và các trận đánh tiêu biểu', '#92400E'),
    ('Độc lập & Cách mạng', 'doc-lap-cach-mang', 'Hành trình giành độc lập hiện đại thế kỷ XX', '#047857'),
    ('Danh nhân văn hóa', 'danh-nhan-van-hoa', 'Những nhân vật có đóng góp lớn cho văn hóa, tư tưởng', '#6D28D9')
ON CONFLICT (slug) DO UPDATE SET
    ten_chu_de = EXCLUDED.ten_chu_de,
    mo_ta = EXCLUDED.mo_ta,
    mau_hien_thi = EXCLUDED.mau_hien_thi;

INSERT INTO tb_chu_de_su_kien (chu_de_id, su_kien_id)
SELECT cd.id, sk.id
FROM (VALUES
    ('chong-ngoai-xam', 'khoi-nghia-hai-ba-trung'),
    ('chong-ngoai-xam', 'chien-thang-bach-dang-938'),
    ('quan-su-thuy-chien', 'chien-thang-bach-dang-938'),
    ('xay-dung-dat-nuoc', 'dep-loan-12-su-quan-968'),
    ('chong-ngoai-xam', 'chien-thang-bach-dang-981'),
    ('quan-su-thuy-chien', 'chien-thang-bach-dang-981'),
    ('xay-dung-dat-nuoc', 'chieu-doi-do-thang-long-1010'),
    ('chong-ngoai-xam', 'chien-thang-song-nhu-nguyet-1077'),
    ('quan-su-thuy-chien', 'chien-thang-song-nhu-nguyet-1077'),
    ('chong-ngoai-xam', 'chien-thang-bach-dang-1288'),
    ('quan-su-thuy-chien', 'chien-thang-bach-dang-1288'),
    ('chong-ngoai-xam', 'chien-thang-chi-lang-1427'),
    ('chong-ngoai-xam', 'chien-thang-ngoc-hoi-dong-da-1789'),
    ('doc-lap-cach-mang', 'ra-di-tim-duong-cuu-nuoc-1911'),
    ('doc-lap-cach-mang', 'tuyen-ngon-doc-lap-1945'),
    ('chong-ngoai-xam', 'chien-thang-dien-bien-phu-1954'),
    ('doc-lap-cach-mang', 'chien-thang-dien-bien-phu-1954')
) AS v(cd_slug, sk_slug)
JOIN tb_chu_de cd ON cd.slug = v.cd_slug
JOIN tb_su_kien sk ON sk.slug = v.sk_slug
ON CONFLICT DO NOTHING;

INSERT INTO tb_chu_de_nhan_vat (chu_de_id, nhan_vat_id)
SELECT cd.id, nv.id
FROM (VALUES
    ('danh-nhan-van-hoa', 'nguyen-trai'),
    ('danh-nhan-van-hoa', 'ho-chi-minh'),
    ('chong-ngoai-xam', 'ngo-quyen'),
    ('chong-ngoai-xam', 'tran-hung-dao'),
    ('chong-ngoai-xam', 'ly-thuong-kiet'),
    ('chong-ngoai-xam', 'quang-trung'),
    ('doc-lap-cach-mang', 'ho-chi-minh'),
    ('doc-lap-cach-mang', 'vo-nguyen-giap')
) AS v(cd_slug, nv_slug)
JOIN tb_chu_de cd ON cd.slug = v.cd_slug
JOIN tb_nhan_vat nv ON nv.slug = v.nv_slug
ON CONFLICT DO NOTHING;

-- ============================================================================
-- 8. NGUON SU LIEU THAM KHAO
-- ============================================================================
INSERT INTO tb_nguon_su_lieu (ten_nguon, tac_gia, nha_xuat_ban, nam_xuat_ban, loai_nguon, ghi_chu)
SELECT v.ten, v.tac_gia, v.nxb, v.nam, v.loai, v.gc
FROM (VALUES
    ('Đại Việt sử ký toàn thư', 'Ngô Sĩ Liên và các sử thần triều Lê', 'NXB Khoa học Xã hội', 1479, 'TU_LIEU_GOC', 'Bộ quốc sử quan trọng bậc nhất ghi chép từ thời Hồng Bàng đến hết nhà Lê sơ.'),
    ('Việt Nam sử lược', 'Trần Trọng Kim', 'NXB Văn hóa Thông tin', 1920, 'SACH', 'Bộ thông sử tiếng Việt ngắn gọn, hệ thống từ thời cổ đại đến đầu thế kỷ XX.'),
    ('Khâm định Việt sử thông giám cương mục', 'Quốc sử quán triều Nguyễn', 'NXB Giáo dục', 1884, 'TU_LIEU_GOC', 'Bộ sử biên niên lớn của triều Nguyễn có chú giải địa lý, nhân vật rõ ràng.')
) AS v(ten, tac_gia, nxb, nam, loai, gc)
WHERE NOT EXISTS (
    SELECT 1 FROM tb_nguon_su_lieu n WHERE n.ten_nguon = v.ten
);

INSERT INTO tb_lien_ket_su_lieu_su_kien (nguon_su_lieu_id, su_kien_id, trich_dan_trang)
SELECT n.id, sk.id, v.td
FROM (VALUES
    ('Đại Việt sử ký toàn thư', 'chien-thang-bach-dang-938', 'Ngoại kỷ, Quyển V'),
    ('Đại Việt sử ký toàn thư', 'chieu-doi-do-thang-long-1010', 'Bản kỷ, Quyển II'),
    ('Đại Việt sử ký toàn thư', 'chien-thang-bach-dang-1288', 'Bản kỷ, Quyển V'),
    ('Đại Việt sử ký toàn thư', 'chien-thang-chi-lang-1427', 'Bản kỷ, Quyển X'),
    ('Việt Nam sử lược', 'chien-thang-ngoc-hoi-dong-da-1789', 'Quyển II, Chương XI'),
    ('Việt Nam sử lược', 'dep-loan-12-su-quan-968', 'Quyển I, Chương VII')
) AS v(ten_nguon, sk_slug, td)
JOIN tb_nguon_su_lieu n ON n.ten_nguon = v.ten_nguon
JOIN tb_su_kien sk ON sk.slug = v.sk_slug
ON CONFLICT (nguon_su_lieu_id, su_kien_id) DO NOTHING;

COMMIT;
