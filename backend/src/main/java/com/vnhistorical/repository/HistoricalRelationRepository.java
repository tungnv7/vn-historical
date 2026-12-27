package com.vnhistorical.repository;

import com.vnhistorical.dto.ChuDeDto;
import com.vnhistorical.dto.DiaDanhDetailDto;
import com.vnhistorical.dto.DiaDanhDto;
import com.vnhistorical.dto.NhanVatDetailDto;
import com.vnhistorical.dto.NhanVatDto;
import com.vnhistorical.dto.SuKienDetailDto;
import com.vnhistorical.dto.SuKienDto;
import com.vnhistorical.dto.TrieuDaiDetailDto;
import lombok.RequiredArgsConstructor;
import org.springframework.jdbc.core.namedparam.MapSqlParameterSource;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

@Repository
@RequiredArgsConstructor
public class HistoricalRelationRepository {

    private final NamedParameterJdbcTemplate jdbc;

    private static Integer getNullableInt(ResultSet rs, String col) throws SQLException {
        int value = rs.getInt(col);
        return rs.wasNull() ? null : value;
    }

    private static Short getNullableShort(ResultSet rs, String col) throws SQLException {
        short value = rs.getShort(col);
        return rs.wasNull() ? null : value;
    }

    private static Long getNullableLong(ResultSet rs, String col) throws SQLException {
        long value = rs.getLong(col);
        return rs.wasNull() ? null : value;
    }

    public List<SuKienDto> searchSuKien(
            String keyword,
            Long thoiKyId,
            Long trieuDaiId,
            String loai,
            String chuDeSlug
    ) {
        StringBuilder sql = new StringBuilder("""
                SELECT sk.id,
                       tk.id AS thoi_ky_id, tk.ten_thoi_ky,
                       td.id AS trieu_dai_id, td.ten_trieu_dai,
                       sk.ten_su_kien, sk.slug, sk.loai_su_kien,
                       sk.nam_bat_dau, sk.thang_bat_dau, sk.ngay_bat_dau,
                       sk.nam_ket_thuc, sk.thang_ket_thuc, sk.ngay_ket_thuc,
                       sk.moc_thoi_gian_uoc_luong, sk.tom_tat, sk.noi_dung,
                       sk.y_nghia_lich_su, sk.anh_dai_dien,
                       ct.phe_ta, ct.phe_dich, ct.luc_luong_ta, ct.luc_luong_dich,
                       ct.ket_qua, ct.chien_thuat, ct.dien_bien
                FROM tb_su_kien sk
                JOIN tb_thoi_ky tk ON tk.id = sk.thoi_ky_id
                LEFT JOIN tb_trieu_dai td ON td.id = sk.trieu_dai_id
                LEFT JOIN tb_chi_tiet_tran_danh ct ON ct.su_kien_id = sk.id
                WHERE sk.trang_thai = 'CONG_KHAI'
                """);

        MapSqlParameterSource params = new MapSqlParameterSource();

        if (keyword != null && !keyword.isBlank()) {
            sql.append(" AND fn_chuan_hoa_tim_kiem(sk.ten_su_kien) LIKE '%' || fn_chuan_hoa_tim_kiem(:q) || '%'");
            params.addValue("q", keyword.trim());
        }
        if (thoiKyId != null) {
            sql.append(" AND sk.thoi_ky_id = :thoiKyId");
            params.addValue("thoiKyId", thoiKyId);
        }
        if (trieuDaiId != null) {
            sql.append(" AND sk.trieu_dai_id = :trieuDaiId");
            params.addValue("trieuDaiId", trieuDaiId);
        }
        if (loai != null && !loai.isBlank()) {
            sql.append(" AND sk.loai_su_kien = :loai");
            params.addValue("loai", loai.trim().toUpperCase());
        }
        if (chuDeSlug != null && !chuDeSlug.isBlank()) {
            sql.append("""
                     AND EXISTS (
                        SELECT 1 FROM tb_chu_de_su_kien csk
                        JOIN tb_chu_de cd ON cd.id = csk.chu_de_id
                        WHERE csk.su_kien_id = sk.id AND cd.slug = :chuDeSlug
                    )
                    """);
            params.addValue("chuDeSlug", chuDeSlug.trim());
        }

        sql.append(" ORDER BY sk.nam_bat_dau ASC, sk.thang_bat_dau ASC NULLS LAST, sk.ngay_bat_dau ASC NULLS LAST, sk.id ASC");

        return jdbc.query(sql.toString(), params, (rs, rowNum) -> {
            String pheTa = rs.getString("phe_ta");
            String pheDich = rs.getString("phe_dich");
            String lucLuongTa = rs.getString("luc_luong_ta");
            String lucLuongDich = rs.getString("luc_luong_dich");
            String ketQua = rs.getString("ket_qua");
            String chienThuat = rs.getString("chien_thuat");
            String dienBien = rs.getString("dien_bien");

            SuKienDto.ChiTietTranDanhDto ct = (pheTa != null || pheDich != null || ketQua != null || chienThuat != null || dienBien != null)
                    ? new SuKienDto.ChiTietTranDanhDto(pheTa, pheDich, lucLuongTa, lucLuongDich, ketQua, chienThuat, dienBien)
                    : null;

            return new SuKienDto(
                    rs.getLong("id"),
                    getNullableLong(rs, "thoi_ky_id"),
                    rs.getString("ten_thoi_ky"),
                    getNullableLong(rs, "trieu_dai_id"),
                    rs.getString("ten_trieu_dai"),
                    rs.getString("ten_su_kien"),
                    rs.getString("slug"),
                    rs.getString("loai_su_kien"),
                    rs.getInt("nam_bat_dau"),
                    getNullableShort(rs, "thang_bat_dau"),
                    getNullableShort(rs, "ngay_bat_dau"),
                    getNullableInt(rs, "nam_ket_thuc"),
                    getNullableShort(rs, "thang_ket_thuc"),
                    getNullableShort(rs, "ngay_ket_thuc"),
                    rs.getBoolean("moc_thoi_gian_uoc_luong"),
                    rs.getString("tom_tat"),
                    rs.getString("noi_dung"),
                    rs.getString("y_nghia_lich_su"),
                    rs.getString("anh_dai_dien"),
                    ct
            );
        });
    }

    public List<NhanVatDto> searchNhanVat(String keyword, String phanLoai, Long trieuDaiId) {
        StringBuilder sql = new StringBuilder("""
                SELECT nv.id, nv.ho_ten, nv.slug, nv.ten_khac,
                       nv.nam_sinh, nv.nam_mat, nv.nam_sinh_uoc_luong, nv.nam_mat_uoc_luong,
                       nv.phan_loai, nv.tieu_su, nv.dong_gop, nv.anh_chan_dung
                FROM tb_nhan_vat nv
                WHERE nv.trang_thai = 'CONG_KHAI'
                """);

        MapSqlParameterSource params = new MapSqlParameterSource();

        if (keyword != null && !keyword.isBlank()) {
            sql.append(" AND (fn_chuan_hoa_tim_kiem(nv.ho_ten) LIKE '%' || fn_chuan_hoa_tim_kiem(:q) || '%'");
            sql.append(" OR fn_chuan_hoa_tim_kiem(COALESCE(nv.ten_khac, '')) LIKE '%' || fn_chuan_hoa_tim_kiem(:q) || '%')");
            params.addValue("q", keyword.trim());
        }
        if (phanLoai != null && !phanLoai.isBlank()) {
            sql.append(" AND nv.phan_loai = :phanLoai");
            params.addValue("phanLoai", phanLoai.trim().toUpperCase());
        }
        if (trieuDaiId != null) {
            sql.append("""
                     AND EXISTS (
                        SELECT 1 FROM tb_nhan_vat_trieu_dai ntd
                        WHERE ntd.nhan_vat_id = nv.id AND ntd.trieu_dai_id = :trieuDaiId
                    )
                    """);
            params.addValue("trieuDaiId", trieuDaiId);
        }

        sql.append(" ORDER BY nv.nam_sinh ASC NULLS LAST, nv.ho_ten ASC");

        return jdbc.query(sql.toString(), params, (rs, rowNum) -> new NhanVatDto(
                rs.getLong("id"),
                rs.getString("ho_ten"),
                rs.getString("slug"),
                rs.getString("ten_khac"),
                getNullableInt(rs, "nam_sinh"),
                getNullableInt(rs, "nam_mat"),
                rs.getBoolean("nam_sinh_uoc_luong"),
                rs.getBoolean("nam_mat_uoc_luong"),
                rs.getString("phan_loai"),
                rs.getString("tieu_su"),
                rs.getString("dong_gop"),
                rs.getString("anh_chan_dung")
        ));
    }

    public List<DiaDanhDto> searchDiaDanh(String keyword, String loai, String tinhThanh) {
        StringBuilder sql = new StringBuilder("""
                SELECT dd.id, dd.ten_dia_danh, dd.slug, dd.ten_co, dd.loai_dia_danh,
                       dd.tinh_thanh, dd.dia_chi, dd.vi_do, dd.kinh_do, dd.mo_ta, dd.anh_dai_dien
                FROM tb_dia_danh dd
                WHERE 1=1
                """);

        MapSqlParameterSource params = new MapSqlParameterSource();

        if (keyword != null && !keyword.isBlank()) {
            sql.append(" AND (fn_chuan_hoa_tim_kiem(dd.ten_dia_danh) LIKE '%' || fn_chuan_hoa_tim_kiem(:q) || '%'");
            sql.append(" OR fn_chuan_hoa_tim_kiem(COALESCE(dd.ten_co, '')) LIKE '%' || fn_chuan_hoa_tim_kiem(:q) || '%')");
            params.addValue("q", keyword.trim());
        }
        if (loai != null && !loai.isBlank()) {
            sql.append(" AND dd.loai_dia_danh = :loai");
            params.addValue("loai", loai.trim().toUpperCase());
        }
        if (tinhThanh != null && !tinhThanh.isBlank()) {
            sql.append(" AND fn_chuan_hoa_tim_kiem(COALESCE(dd.tinh_thanh, '')) LIKE '%' || fn_chuan_hoa_tim_kiem(:tinhThanh) || '%'");
            params.addValue("tinhThanh", tinhThanh.trim());
        }

        sql.append(" ORDER BY dd.ten_dia_danh ASC");

        return jdbc.query(sql.toString(), params, (rs, rowNum) -> new DiaDanhDto(
                rs.getLong("id"),
                rs.getString("ten_dia_danh"),
                rs.getString("slug"),
                rs.getString("ten_co"),
                rs.getString("loai_dia_danh"),
                rs.getString("tinh_thanh"),
                rs.getString("dia_chi"),
                rs.getBigDecimal("vi_do"),
                rs.getBigDecimal("kinh_do"),
                rs.getString("mo_ta"),
                rs.getString("anh_dai_dien")
        ));
    }

    public List<ChuDeDto> getAllChuDe() {
        String sql = """
                SELECT cd.id, cd.ten_chu_de, cd.slug, cd.mo_ta, cd.mau_hien_thi,
                       COUNT(DISTINCT sk.id) AS so_su_kien
                FROM tb_chu_de cd
                LEFT JOIN tb_chu_de_su_kien csk ON csk.chu_de_id = cd.id
                LEFT JOIN tb_su_kien sk ON sk.id = csk.su_kien_id AND sk.trang_thai = 'CONG_KHAI'
                GROUP BY cd.id, cd.ten_chu_de, cd.slug, cd.mo_ta, cd.mau_hien_thi
                ORDER BY cd.ten_chu_de ASC
                """;
        return jdbc.query(sql, (rs, rowNum) -> new ChuDeDto(
                rs.getLong("id"),
                rs.getString("ten_chu_de"),
                rs.getString("slug"),
                rs.getString("mo_ta"),
                rs.getString("mau_hien_thi"),
                rs.getLong("so_su_kien")
        ));
    }

    public List<SuKienDetailDto.NhanVatLienQuanDto> getNhanVatBySuKien(Long suKienId) {
        String sql = """
                SELECT nv.id, nv.ho_ten, nv.slug, nv.phan_loai, snv.vai_tro, snv.phe_tham_chien
                FROM tb_su_kien_nhan_vat snv
                JOIN tb_nhan_vat nv ON nv.id = snv.nhan_vat_id
                WHERE snv.su_kien_id = :id AND nv.trang_thai = 'CONG_KHAI'
                ORDER BY nv.nam_sinh ASC NULLS LAST, nv.ho_ten ASC
                """;
        return jdbc.query(sql, new MapSqlParameterSource("id", suKienId), (rs, rowNum) ->
                new SuKienDetailDto.NhanVatLienQuanDto(
                        rs.getLong("id"),
                        rs.getString("ho_ten"),
                        rs.getString("slug"),
                        rs.getString("phan_loai"),
                        rs.getString("vai_tro"),
                        rs.getString("phe_tham_chien")
                ));
    }

    public List<SuKienDetailDto.DiaDanhLienQuanDto> getDiaDanhBySuKien(Long suKienId) {
        String sql = """
                SELECT dd.id, dd.ten_dia_danh, dd.slug, dd.loai_dia_danh, dd.tinh_thanh, sdd.vai_tro_dia_diem
                FROM tb_su_kien_dia_danh sdd
                JOIN tb_dia_danh dd ON dd.id = sdd.dia_danh_id
                WHERE sdd.su_kien_id = :id
                ORDER BY dd.ten_dia_danh ASC
                """;
        return jdbc.query(sql, new MapSqlParameterSource("id", suKienId), (rs, rowNum) ->
                new SuKienDetailDto.DiaDanhLienQuanDto(
                        rs.getLong("id"),
                        rs.getString("ten_dia_danh"),
                        rs.getString("slug"),
                        rs.getString("loai_dia_danh"),
                        rs.getString("tinh_thanh"),
                        rs.getString("vai_tro_dia_diem")
                ));
    }

    public List<ChuDeDto> getChuDeBySuKien(Long suKienId) {
        return getChuDeByJoin("tb_chu_de_su_kien", "su_kien_id", suKienId);
    }

    public List<ChuDeDto> getChuDeByNhanVat(Long nhanVatId) {
        return getChuDeByJoin("tb_chu_de_nhan_vat", "nhan_vat_id", nhanVatId);
    }

    public List<ChuDeDto> getChuDeByDiaDanh(Long diaDanhId) {
        return getChuDeByJoin("tb_chu_de_dia_danh", "dia_danh_id", diaDanhId);
    }

    public List<ChuDeDto> getChuDeByTrieuDai(Long trieuDaiId) {
        return getChuDeByJoin("tb_chu_de_trieu_dai", "trieu_dai_id", trieuDaiId);
    }

    private List<ChuDeDto> getChuDeByJoin(String joinTable, String fkColumn, Long id) {
        String sql = "SELECT cd.id, cd.ten_chu_de, cd.slug, cd.mo_ta, cd.mau_hien_thi " +
                "FROM " + joinTable + " j JOIN tb_chu_de cd ON cd.id = j.chu_de_id " +
                "WHERE j." + fkColumn + " = :id ORDER BY cd.ten_chu_de ASC";
        return jdbc.query(sql, new MapSqlParameterSource("id", id), (rs, rowNum) -> new ChuDeDto(
                rs.getLong("id"),
                rs.getString("ten_chu_de"),
                rs.getString("slug"),
                rs.getString("mo_ta"),
                rs.getString("mau_hien_thi"),
                null
        ));
    }

    public List<SuKienDetailDto.NguonSuLieuDto> getNguonSuLieuBySuKien(Long suKienId) {
        String sql = """
                SELECT n.id, n.ten_nguon, n.tac_gia, n.nam_xuat_ban, n.loai_nguon,
                       lk.trich_dan_trang, n.duong_dan_tham_khao
                FROM tb_lien_ket_su_lieu_su_kien lk
                JOIN tb_nguon_su_lieu n ON n.id = lk.nguon_su_lieu_id
                WHERE lk.su_kien_id = :id
                ORDER BY n.nam_xuat_ban ASC NULLS LAST, n.ten_nguon ASC
                """;
        return jdbc.query(sql, new MapSqlParameterSource("id", suKienId), (rs, rowNum) ->
                new SuKienDetailDto.NguonSuLieuDto(
                        rs.getLong("id"),
                        rs.getString("ten_nguon"),
                        rs.getString("tac_gia"),
                        getNullableInt(rs, "nam_xuat_ban"),
                        rs.getString("loai_nguon"),
                        rs.getString("trich_dan_trang"),
                        rs.getString("duong_dan_tham_khao")
                ));
    }

    public List<NhanVatDetailDto.SuKienThamGiaDto> getSuKienByNhanVat(Long nhanVatId) {
        String sql = """
                SELECT sk.id, sk.ten_su_kien, sk.slug, sk.loai_su_kien, sk.nam_bat_dau,
                       snv.vai_tro, snv.phe_tham_chien
                FROM tb_su_kien_nhan_vat snv
                JOIN tb_su_kien sk ON sk.id = snv.su_kien_id
                WHERE snv.nhan_vat_id = :id AND sk.trang_thai = 'CONG_KHAI'
                ORDER BY sk.nam_bat_dau ASC, sk.id ASC
                """;
        return jdbc.query(sql, new MapSqlParameterSource("id", nhanVatId), (rs, rowNum) ->
                new NhanVatDetailDto.SuKienThamGiaDto(
                        rs.getLong("id"),
                        rs.getString("ten_su_kien"),
                        rs.getString("slug"),
                        rs.getString("loai_su_kien"),
                        rs.getInt("nam_bat_dau"),
                        rs.getString("vai_tro"),
                        rs.getString("phe_tham_chien")
                ));
    }

    public List<NhanVatDetailDto.DiaDanhLienQuanDto> getDiaDanhByNhanVat(Long nhanVatId) {
        String sql = """
                SELECT dd.id, dd.ten_dia_danh, dd.slug, dd.tinh_thanh, ndd.loai_lien_ket, ndd.ghi_chu
                FROM tb_nhan_vat_dia_danh ndd
                JOIN tb_dia_danh dd ON dd.id = ndd.dia_danh_id
                WHERE ndd.nhan_vat_id = :id
                ORDER BY ndd.loai_lien_ket ASC, dd.ten_dia_danh ASC
                """;
        return jdbc.query(sql, new MapSqlParameterSource("id", nhanVatId), (rs, rowNum) ->
                new NhanVatDetailDto.DiaDanhLienQuanDto(
                        rs.getLong("id"),
                        rs.getString("ten_dia_danh"),
                        rs.getString("slug"),
                        rs.getString("tinh_thanh"),
                        rs.getString("loai_lien_ket"),
                        rs.getString("ghi_chu")
                ));
    }

    public List<NhanVatDetailDto.TrieuDaiLienQuanDto> getTrieuDaiByNhanVat(Long nhanVatId) {
        String sql = """
                SELECT td.id, td.ten_trieu_dai, td.slug, ntd.chuc_danh,
                       ntd.nam_bat_dau, ntd.nam_ket_thuc, ntd.ghi_chu
                FROM tb_nhan_vat_trieu_dai ntd
                JOIN tb_trieu_dai td ON td.id = ntd.trieu_dai_id
                WHERE ntd.nhan_vat_id = :id
                ORDER BY COALESCE(ntd.nam_bat_dau, td.nam_bat_dau) ASC, td.id ASC
                """;
        return jdbc.query(sql, new MapSqlParameterSource("id", nhanVatId), (rs, rowNum) ->
                new NhanVatDetailDto.TrieuDaiLienQuanDto(
                        rs.getLong("id"),
                        rs.getString("ten_trieu_dai"),
                        rs.getString("slug"),
                        rs.getString("chuc_danh"),
                        getNullableInt(rs, "nam_bat_dau"),
                        getNullableInt(rs, "nam_ket_thuc"),
                        rs.getString("ghi_chu")
                ));
    }

    public List<NhanVatDetailDto.QuanHeDto> getQuanHeByNhanVat(Long nhanVatId) {
        String sql = """
                SELECT qh.id,
                       CASE WHEN qh.nhan_vat_goc_id = :id THEN lq.id ELSE goc.id END AS target_id,
                       CASE WHEN qh.nhan_vat_goc_id = :id THEN lq.ho_ten ELSE goc.ho_ten END AS target_name,
                       CASE WHEN qh.nhan_vat_goc_id = :id THEN lq.slug ELSE goc.slug END AS target_slug,
                       qh.loai_quan_he,
                       CASE WHEN qh.nhan_vat_goc_id = :id THEN 'DI_RA' ELSE 'DI_VAO' END AS huong,
                       qh.mo_ta
                FROM tb_quan_he_nhan_vat qh
                JOIN tb_nhan_vat goc ON goc.id = qh.nhan_vat_goc_id
                JOIN tb_nhan_vat lq ON lq.id = qh.nhan_vat_lien_quan_id
                WHERE (qh.nhan_vat_goc_id = :id AND lq.trang_thai = 'CONG_KHAI')
                   OR (qh.nhan_vat_lien_quan_id = :id AND goc.trang_thai = 'CONG_KHAI')
                ORDER BY qh.loai_quan_he ASC, target_name ASC
                """;
        return jdbc.query(sql, new MapSqlParameterSource("id", nhanVatId), (rs, rowNum) ->
                new NhanVatDetailDto.QuanHeDto(
                        rs.getLong("id"),
                        rs.getLong("target_id"),
                        rs.getString("target_name"),
                        rs.getString("target_slug"),
                        rs.getString("loai_quan_he"),
                        rs.getString("huong"),
                        rs.getString("mo_ta")
                ));
    }

    public List<DiaDanhDetailDto.TenLichSuDto> getTenLichSuByDiaDanh(Long diaDanhId) {
        String sql = """
                SELECT id, ten_dia_danh, nam_bat_dau, nam_ket_thuc, ghi_chu
                FROM tb_ten_dia_danh_lich_su
                WHERE dia_danh_id = :id
                ORDER BY nam_bat_dau ASC NULLS LAST, id ASC
                """;
        return jdbc.query(sql, new MapSqlParameterSource("id", diaDanhId), (rs, rowNum) ->
                new DiaDanhDetailDto.TenLichSuDto(
                        rs.getLong("id"),
                        rs.getString("ten_dia_danh"),
                        getNullableInt(rs, "nam_bat_dau"),
                        getNullableInt(rs, "nam_ket_thuc"),
                        rs.getString("ghi_chu")
                ));
    }

    public List<DiaDanhDetailDto.SuKienDiaDanhDto> getSuKienByDiaDanh(Long diaDanhId) {
        String sql = """
                SELECT sk.id, sk.ten_su_kien, sk.slug, sk.loai_su_kien, sk.nam_bat_dau, sdd.vai_tro_dia_diem
                FROM tb_su_kien_dia_danh sdd
                JOIN tb_su_kien sk ON sk.id = sdd.su_kien_id
                WHERE sdd.dia_danh_id = :id AND sk.trang_thai = 'CONG_KHAI'
                ORDER BY sk.nam_bat_dau ASC, sk.id ASC
                """;
        return jdbc.query(sql, new MapSqlParameterSource("id", diaDanhId), (rs, rowNum) ->
                new DiaDanhDetailDto.SuKienDiaDanhDto(
                        rs.getLong("id"),
                        rs.getString("ten_su_kien"),
                        rs.getString("slug"),
                        rs.getString("loai_su_kien"),
                        rs.getInt("nam_bat_dau"),
                        rs.getString("vai_tro_dia_diem")
                ));
    }

    public List<DiaDanhDetailDto.NhanVatDiaDanhDto> getNhanVatByDiaDanh(Long diaDanhId) {
        String sql = """
                SELECT nv.id, nv.ho_ten, nv.slug, nv.phan_loai, ndd.loai_lien_ket, ndd.ghi_chu
                FROM tb_nhan_vat_dia_danh ndd
                JOIN tb_nhan_vat nv ON nv.id = ndd.nhan_vat_id
                WHERE ndd.dia_danh_id = :id AND nv.trang_thai = 'CONG_KHAI'
                ORDER BY nv.nam_sinh ASC NULLS LAST, nv.ho_ten ASC
                """;
        return jdbc.query(sql, new MapSqlParameterSource("id", diaDanhId), (rs, rowNum) ->
                new DiaDanhDetailDto.NhanVatDiaDanhDto(
                        rs.getLong("id"),
                        rs.getString("ho_ten"),
                        rs.getString("slug"),
                        rs.getString("phan_loai"),
                        rs.getString("loai_lien_ket"),
                        rs.getString("ghi_chu")
                ));
    }

    public List<TrieuDaiDetailDto.SuKienTomTatDto> getSuKienByTrieuDai(Long trieuDaiId) {
        String sql = """
                SELECT id, ten_su_kien, slug, loai_su_kien, nam_bat_dau, tom_tat
                FROM tb_su_kien
                WHERE trieu_dai_id = :id AND trang_thai = 'CONG_KHAI'
                ORDER BY nam_bat_dau ASC, thang_bat_dau ASC NULLS LAST, id ASC
                """;
        return jdbc.query(sql, new MapSqlParameterSource("id", trieuDaiId), (rs, rowNum) ->
                new TrieuDaiDetailDto.SuKienTomTatDto(
                        rs.getLong("id"),
                        rs.getString("ten_su_kien"),
                        rs.getString("slug"),
                        rs.getString("loai_su_kien"),
                        rs.getInt("nam_bat_dau"),
                        rs.getString("tom_tat")
                ));
    }

    public List<TrieuDaiDetailDto.NhanVatTrieuDaiDto> getNhanVatByTrieuDai(Long trieuDaiId) {
        String sql = """
                SELECT nv.id, nv.ho_ten, nv.slug, nv.phan_loai, ntd.chuc_danh, ntd.nam_bat_dau, ntd.nam_ket_thuc
                FROM tb_nhan_vat_trieu_dai ntd
                JOIN tb_nhan_vat nv ON nv.id = ntd.nhan_vat_id
                WHERE ntd.trieu_dai_id = :id AND nv.trang_thai = 'CONG_KHAI'
                ORDER BY COALESCE(ntd.nam_bat_dau, nv.nam_sinh) ASC NULLS LAST, nv.ho_ten ASC
                """;
        return jdbc.query(sql, new MapSqlParameterSource("id", trieuDaiId), (rs, rowNum) ->
                new TrieuDaiDetailDto.NhanVatTrieuDaiDto(
                        rs.getLong("id"),
                        rs.getString("ho_ten"),
                        rs.getString("slug"),
                        rs.getString("phan_loai"),
                        rs.getString("chuc_danh"),
                        getNullableInt(rs, "nam_bat_dau"),
                        getNullableInt(rs, "nam_ket_thuc")
                ));
    }
}
