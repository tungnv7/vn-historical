package com.vnhistorical.dto;

import com.vnhistorical.entity.ChiTietTranDanh;
import com.vnhistorical.entity.SuKien;

public record SuKienDto(
        Long id,
        Long thoiKyId,
        String tenThoiKy,
        Long trieuDaiId,
        String tenTrieuDai,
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
        ChiTietTranDanhDto chiTietTranDanh
) {
    public record ChiTietTranDanhDto(
            String pheTa,
            String pheDich,
            String lucLuongTa,
            String lucLuongDich,
            String ketQua,
            String chienThuat,
            String dienBien
    ) {
        public static ChiTietTranDanhDto from(ChiTietTranDanh entity) {
            if (entity == null) {
                return null;
            }
            return new ChiTietTranDanhDto(
                    entity.getPheTa(),
                    entity.getPheDich(),
                    entity.getLucLuongTa(),
                    entity.getLucLuongDich(),
                    entity.getKetQua(),
                    entity.getChienThuat(),
                    entity.getDienBien()
            );
        }
    }

    public static SuKienDto from(SuKien entity) {
        return new SuKienDto(
                entity.getId(),
                entity.getThoiKy() != null ? entity.getThoiKy().getId() : null,
                entity.getThoiKy() != null ? entity.getThoiKy().getTenThoiKy() : null,
                entity.getTrieuDai() != null ? entity.getTrieuDai().getId() : null,
                entity.getTrieuDai() != null ? entity.getTrieuDai().getTenTrieuDai() : null,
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
                ChiTietTranDanhDto.from(entity.getChiTietTranDanh())
        );
    }
}
