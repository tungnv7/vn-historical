package com.vnhistorical.dto;

import com.vnhistorical.entity.ThoiKy;

public record ThoiKyDto(
        Long id,
        String tenThoiKy,
        String slug,
        Integer namBatDau,
        Integer namKetThuc,
        String tomTat,
        String moTa,
        Integer thuTuHienThi
) {
    public static ThoiKyDto from(ThoiKy entity) {
        return new ThoiKyDto(
                entity.getId(),
                entity.getTenThoiKy(),
                entity.getSlug(),
                entity.getNamBatDau(),
                entity.getNamKetThuc(),
                entity.getTomTat(),
                entity.getMoTa(),
                entity.getThuTuHienThi()
        );
    }
}
