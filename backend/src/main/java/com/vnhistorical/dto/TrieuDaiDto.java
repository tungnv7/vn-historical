package com.vnhistorical.dto;

import com.vnhistorical.entity.TrieuDai;

public record TrieuDaiDto(
        Long id,
        Long thoiKyId,
        String tenTrieuDai,
        String slug,
        String kinhDo,
        String nguoiSangLap,
        Integer namBatDau,
        Integer namKetThuc,
        String tomTat,
        String moTa,
        String anhDaiDien
) {
    public static TrieuDaiDto from(TrieuDai entity) {
        return new TrieuDaiDto(
                entity.getId(),
                entity.getThoiKy().getId(),
                entity.getTenTrieuDai(),
                entity.getSlug(),
                entity.getKinhDo(),
                entity.getNguoiSangLap(),
                entity.getNamBatDau(),
                entity.getNamKetThuc(),
                entity.getTomTat(),
                entity.getMoTa(),
                entity.getAnhDaiDien()
        );
    }
}
