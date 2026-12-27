package com.vnhistorical.dto;

import com.vnhistorical.entity.NhanVat;

public record NhanVatDto(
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
        String anhChanDung
) {
    public static NhanVatDto from(NhanVat entity) {
        return new NhanVatDto(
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
                entity.getAnhChanDung()
        );
    }
}
