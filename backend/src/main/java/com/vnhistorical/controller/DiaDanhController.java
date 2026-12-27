package com.vnhistorical.controller;

import com.vnhistorical.dto.DiaDanhDetailDto;
import com.vnhistorical.dto.DiaDanhDto;
import com.vnhistorical.service.HistoricalQueryService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/v1/dia-danh")
@RequiredArgsConstructor
public class DiaDanhController {

    private final HistoricalQueryService queryService;

    @GetMapping
    public List<DiaDanhDto> getDiaDanh(
            @RequestParam(required = false) String q,
            @RequestParam(required = false) String loai,
            @RequestParam(required = false) String tinhThanh
    ) {
        return queryService.getDiaDanh(q, loai, tinhThanh);
    }

    @GetMapping("/{slug}")
    public DiaDanhDetailDto getDiaDanhBySlug(@PathVariable String slug) {
        return queryService.getDiaDanhBySlug(slug);
    }
}
