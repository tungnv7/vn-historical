package com.vnhistorical.controller;

import com.vnhistorical.dto.ThoiKyDto;
import com.vnhistorical.dto.TrieuDaiDetailDto;
import com.vnhistorical.dto.TrieuDaiDto;
import com.vnhistorical.service.HistoricalQueryService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/v1")
@RequiredArgsConstructor
public class TimelineController {

    private final HistoricalQueryService queryService;

    @GetMapping("/thoi-ky")
    public List<ThoiKyDto> getAllThoiKy() {
        return queryService.getAllThoiKy();
    }

    @GetMapping("/trieu-dai")
    public List<TrieuDaiDto> getTrieuDai(@RequestParam(required = false) Long thoiKyId) {
        return queryService.getTrieuDai(thoiKyId);
    }

    @GetMapping("/trieu-dai/{slug}")
    public TrieuDaiDetailDto getTrieuDaiBySlug(@PathVariable String slug) {
        return queryService.getTrieuDaiBySlug(slug);
    }
}
