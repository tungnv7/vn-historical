package com.vnhistorical.dto;

public record ChuDeDto(
        Long id,
        String tenChuDe,
        String slug,
        String moTa,
        String mauHienThi,
        Long soSuKien
) {
}
