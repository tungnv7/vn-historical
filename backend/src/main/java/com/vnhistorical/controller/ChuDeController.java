package com.vnhistorical.controller;

import com.vnhistorical.dto.ChuDeDto;
import com.vnhistorical.service.HistoricalQueryService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/v1/chu-de")
@RequiredArgsConstructor
public class ChuDeController {

    private final HistoricalQueryService queryService;

    @GetMapping
    public List<ChuDeDto> getAllChuDe() {
        return queryService.getAllChuDe();
    }
}
