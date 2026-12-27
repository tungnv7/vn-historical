package com.vnhistorical.dto;

import com.vnhistorical.entity.DiaDanh;

import java.math.BigDecimal;
import java.util.List;

public record DiaDanhDetailDto(
        Long id,
        String tenDiaDanh,
        String slug,
        String tenCo,
        String loaiDiaDanh,
        String tinhThanh,
        String diaChi,
        BigDecimal viDo,
        BigDecimal kinhDo,
        String moTa,
        String anhDaiDien,
        List<TenLichSuDto> tenLichSu,
        List<SuKienDiaDanhDto> suKienLienQuan,
        List<NhanVatDiaDanhDto> nhanVatLienQuan,
        List<ChuDeDto> chuDe
) {
    public record TenLichSuDto(
            Long id,
            String tenDiaDanh,
            Integer namBatDau,
            Integer namKetThuc,
            String ghiChu
    ) {
    }

    public record SuKienDiaDanhDto(
            Long id,
            String tenSuKien,
            String slug,
            String loaiSuKien,
            Integer namBatDau,
            String vaiTroDiaDiem
    ) {
    }

    public record NhanVatDiaDanhDto(
            Long id,
            String hoTen,
            String slug,
            String phanLoai,
            String loaiLienKet,
            String ghiChu
    ) {
    }

    public static DiaDanhDetailDto from(
            DiaDanh entity,
            List<TenLichSuDto> tenLichSu,
            List<SuKienDiaDanhDto> suKienLienQuan,
            List<NhanVatDiaDanhDto> nhanVatLienQuan,
            List<ChuDeDto> chuDe
    ) {
        return new DiaDanhDetailDto(
                entity.getId(),
                entity.getTenDiaDanh(),
                entity.getSlug(),
                entity.getTenCo(),
                entity.getLoaiDiaDanh(),
                entity.getTinhThanh(),
                entity.getDiaChi(),
                entity.getViDo(),
                entity.getKinhDo(),
                entity.getMoTa(),
                entity.getAnhDaiDien(),
                tenLichSu,
                suKienLienQuan,
                nhanVatLienQuan,
                chuDe
        );
    }
}
