package com.vnhistorical.dto;

import com.vnhistorical.entity.TrieuDai;

import java.util.List;

public record TrieuDaiDetailDto(
        Long id,
        Long thoiKyId,
        String tenThoiKy,
        String slugThoiKy,
        String tenTrieuDai,
        String slug,
        String kinhDo,
        String nguoiSangLap,
        Integer namBatDau,
        Integer namKetThuc,
        String tomTat,
        String moTa,
        String anhDaiDien,
        List<SuKienTomTatDto> suKien,
        List<NhanVatTrieuDaiDto> nhanVat,
        List<ChuDeDto> chuDe
) {
    public record SuKienTomTatDto(
            Long id,
            String tenSuKien,
            String slug,
            String loaiSuKien,
            Integer namBatDau,
            String tomTat
    ) {
    }

    public record NhanVatTrieuDaiDto(
            Long id,
            String hoTen,
            String slug,
            String phanLoai,
            String chucDanh,
            Integer namBatDau,
            Integer namKetThuc
    ) {
    }

    public static TrieuDaiDetailDto from(
            TrieuDai entity,
            List<SuKienTomTatDto> suKien,
            List<NhanVatTrieuDaiDto> nhanVat,
            List<ChuDeDto> chuDe
    ) {
        return new TrieuDaiDetailDto(
                entity.getId(),
                entity.getThoiKy().getId(),
                entity.getThoiKy().getTenThoiKy(),
                entity.getThoiKy().getSlug(),
                entity.getTenTrieuDai(),
                entity.getSlug(),
                entity.getKinhDo(),
                entity.getNguoiSangLap(),
                entity.getNamBatDau(),
                entity.getNamKetThuc(),
                entity.getTomTat(),
                entity.getMoTa(),
                entity.getAnhDaiDien(),
                suKien,
                nhanVat,
                chuDe
        );
    }
}
