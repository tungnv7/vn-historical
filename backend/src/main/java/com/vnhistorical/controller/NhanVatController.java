package com.vnhistorical.controller;

import com.vnhistorical.dto.NhanVatDetailDto;
import com.vnhistorical.dto.NhanVatDto;
import com.vnhistorical.service.HistoricalQueryService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/v1/nhan-vat")
@RequiredArgsConstructor
public class NhanVatController {

    private final HistoricalQueryService queryService;

    @GetMapping
    public List<NhanVatDto> getNhanVat(
            @RequestParam(required = false) String q,
            @RequestParam(required = false) String phanLoai,
            @RequestParam(required = false) Long trieuDaiId
    ) {
        return queryService.getNhanVat(q, phanLoai, trieuDaiId);
    }

    @GetMapping("/{slug}")
    public NhanVatDetailDto getNhanVatBySlug(@PathVariable String slug) {
        return queryService.getNhanVatBySlug(slug);
    }
}
