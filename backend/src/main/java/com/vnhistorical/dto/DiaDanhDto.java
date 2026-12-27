package com.vnhistorical.dto;

import com.vnhistorical.entity.DiaDanh;

import java.math.BigDecimal;

public record DiaDanhDto(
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
        String anhDaiDien
) {
    public static DiaDanhDto from(DiaDanh entity) {
        return new DiaDanhDto(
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
                entity.getAnhDaiDien()
        );
    }
}
