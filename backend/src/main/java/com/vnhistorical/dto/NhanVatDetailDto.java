package com.vnhistorical.dto;

import com.vnhistorical.entity.NhanVat;

import java.util.List;

public record NhanVatDetailDto(
        Long id,
        String hoTen,
        String slug,
        String tenKhac,
        Integer namSinh,
        Integer namMat,
        Boolean namSinhUocLuong,
        Boolean namMatUocLuong,
        String phanLoai,
        String tieuSu,
        String dongGop,
        String anhChanDung,
        List<SuKienThamGiaDto> suKienThamGia,
        List<DiaDanhLienQuanDto> diaDanhLienQuan,
        List<TrieuDaiLienQuanDto> trieuDai,
        List<QuanHeDto> quanHe,
        List<ChuDeDto> chuDe
) {
    public record SuKienThamGiaDto(
            Long id,
            String tenSuKien,
            String slug,
            String loaiSuKien,
            Integer namBatDau,
            String vaiTro,
            String pheThamChien
    ) {
    }

    public record DiaDanhLienQuanDto(
            Long id,
            String tenDiaDanh,
            String slug,
            String tinhThanh,
            String loaiLienKet,
            String ghiChu
    ) {
    }

    public record TrieuDaiLienQuanDto(
            Long id,
            String tenTrieuDai,
            String slug,
            String chucDanh,
            Integer namBatDau,
            Integer namKetThuc,
            String ghiChu
    ) {
    }

    public record QuanHeDto(
            Long id,
            Long nhanVatLienQuanId,
            String hoTen,
            String slug,
            String loaiQuanHe,
            String huong,
            String moTa
    ) {
    }

    public static NhanVatDetailDto from(
            NhanVat entity,
            List<SuKienThamGiaDto> suKienThamGia,
            List<DiaDanhLienQuanDto> diaDanhLienQuan,
            List<TrieuDaiLienQuanDto> trieuDai,
            List<QuanHeDto> quanHe,
            List<ChuDeDto> chuDe
    ) {
        return new NhanVatDetailDto(
                entity.getId(),
                entity.getHoTen(),
                entity.getSlug(),
                entity.getTenKhac(),
                entity.getNamSinh(),
                entity.getNamMat(),
                entity.getNamSinhUocLuong(),
                entity.getNamMatUocLuong(),
                entity.getPhanLoai(),
                entity.getTieuSu(),
                entity.getDongGop(),
                entity.getAnhChanDung(),
                suKienThamGia,
                diaDanhLienQuan,
                trieuDai,
                quanHe,
                chuDe
        );
    }
}
