package com.vnhistorical.dto;

import com.vnhistorical.entity.SuKien;

import java.util.List;

public record SuKienDetailDto(
        Long id,
        Long thoiKyId,
        String tenThoiKy,
        String slugThoiKy,
        Long trieuDaiId,
        String tenTrieuDai,
        String slugTrieuDai,
        String tenSuKien,
        String slug,
        String loaiSuKien,
        Integer namBatDau,
        Short thangBatDau,
        Short ngayBatDau,
        Integer namKetThuc,
        Short thangKetThuc,
        Short ngayKetThuc,
        Boolean mocThoiGianUocLuong,
        String tomTat,
        String noiDung,
        String yNghiaLichSu,
        String anhDaiDien,
        SuKienDto.ChiTietTranDanhDto chiTietTranDanh,
        List<NhanVatLienQuanDto> nhanVatLienQuan,
        List<DiaDanhLienQuanDto> diaDanhLienQuan,
        List<ChuDeDto> chuDe,
        List<NguonSuLieuDto> nguonSuLieu
) {
    public record NhanVatLienQuanDto(
            Long id,
            String hoTen,
            String slug,
            String phanLoai,
            String vaiTro,
            String pheThamChien
    ) {
    }

    public record DiaDanhLienQuanDto(
            Long id,
            String tenDiaDanh,
            String slug,
            String loaiDiaDanh,
            String tinhThanh,
            String vaiTroDiaDiem
    ) {
    }

    public record NguonSuLieuDto(
            Long id,
            String tenNguon,
            String tacGia,
            Integer namXuatBan,
            String loaiNguon,
            String trichDanTrang,
            String duongDanThamKhao
    ) {
    }

    public static SuKienDetailDto from(
            SuKien entity,
            List<NhanVatLienQuanDto> nhanVatLienQuan,
            List<DiaDanhLienQuanDto> diaDanhLienQuan,
            List<ChuDeDto> chuDe,
            List<NguonSuLieuDto> nguonSuLieu
    ) {
        return new SuKienDetailDto(
                entity.getId(),
                entity.getThoiKy() != null ? entity.getThoiKy().getId() : null,
                entity.getThoiKy() != null ? entity.getThoiKy().getTenThoiKy() : null,
                entity.getThoiKy() != null ? entity.getThoiKy().getSlug() : null,
                entity.getTrieuDai() != null ? entity.getTrieuDai().getId() : null,
                entity.getTrieuDai() != null ? entity.getTrieuDai().getTenTrieuDai() : null,
                entity.getTrieuDai() != null ? entity.getTrieuDai().getSlug() : null,
                entity.getTenSuKien(),
                entity.getSlug(),
                entity.getLoaiSuKien(),
                entity.getNamBatDau(),
                entity.getThangBatDau(),
                entity.getNgayBatDau(),
                entity.getNamKetThuc(),
                entity.getThangKetThuc(),
                entity.getNgayKetThuc(),
                entity.getMocThoiGianUocLuong(),
                entity.getTomTat(),
                entity.getNoiDung(),
                entity.getYNghiaLichSu(),
                entity.getAnhDaiDien(),
                SuKienDto.ChiTietTranDanhDto.from(entity.getChiTietTranDanh()),
                nhanVatLienQuan,
                diaDanhLienQuan,
                chuDe,
                nguonSuLieu
        );
    }
}
