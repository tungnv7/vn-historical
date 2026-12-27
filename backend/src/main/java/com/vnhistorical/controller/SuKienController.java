package com.vnhistorical.controller;

import com.vnhistorical.dto.SuKienDetailDto;
import com.vnhistorical.dto.SuKienDto;
import com.vnhistorical.service.HistoricalQueryService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/v1/su-kien")
@RequiredArgsConstructor
public class SuKienController {

    private final HistoricalQueryService queryService;

    @GetMapping
    public List<SuKienDto> getSuKien(
            @RequestParam(required = false) String q,
            @RequestParam(required = false) Long thoiKyId,
            @RequestParam(required = false) Long trieuDaiId,
            @RequestParam(required = false) String loai,
            @RequestParam(required = false) String chuDe
    ) {
        return queryService.getSuKien(q, thoiKyId, trieuDaiId, loai, chuDe);
    }

    @GetMapping("/{slug}")
    public SuKienDetailDto getSuKienBySlug(@PathVariable String slug) {
        return queryService.getSuKienBySlug(slug);
    }
}
