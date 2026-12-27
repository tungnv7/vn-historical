package com.vnhistorical.service;

import com.vnhistorical.dto.ChuDeDto;
import com.vnhistorical.dto.DiaDanhDetailDto;
import com.vnhistorical.dto.DiaDanhDto;
import com.vnhistorical.dto.NhanVatDetailDto;
import com.vnhistorical.dto.NhanVatDto;
import com.vnhistorical.dto.SuKienDetailDto;
import com.vnhistorical.dto.SuKienDto;
import com.vnhistorical.dto.ThoiKyDto;
import com.vnhistorical.dto.TrieuDaiDetailDto;
import com.vnhistorical.dto.TrieuDaiDto;
import com.vnhistorical.entity.DiaDanh;
import com.vnhistorical.entity.NhanVat;
import com.vnhistorical.entity.SuKien;
import com.vnhistorical.entity.TrieuDai;
import com.vnhistorical.exception.ResourceNotFoundException;
import com.vnhistorical.repository.DiaDanhRepository;
import com.vnhistorical.repository.HistoricalRelationRepository;
import com.vnhistorical.repository.NhanVatRepository;
import com.vnhistorical.repository.SuKienRepository;
import com.vnhistorical.repository.ThoiKyRepository;
import com.vnhistorical.repository.TrieuDaiRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class HistoricalQueryService {

    private static final String TRANG_THAI_CONG_KHAI = "CONG_KHAI";

    private final ThoiKyRepository thoiKyRepository;
    private final TrieuDaiRepository trieuDaiRepository;
    private final SuKienRepository suKienRepository;
    private final NhanVatRepository nhanVatRepository;
    private final DiaDanhRepository diaDanhRepository;
    private final HistoricalRelationRepository relationRepository;

    public List<ThoiKyDto> getAllThoiKy() {
        return thoiKyRepository.findAllByOrderByThuTuHienThiAscNamBatDauAsc()
                .stream()
                .map(ThoiKyDto::from)
                .toList();
    }

    public List<TrieuDaiDto> getTrieuDai(Long thoiKyId) {
        var list = thoiKyId == null
                ? trieuDaiRepository.findAllByOrderByNamBatDauAsc()
                : trieuDaiRepository.findByThoiKyIdOrderByNamBatDauAsc(thoiKyId);
        return list.stream().map(TrieuDaiDto::from).toList();
    }

    public TrieuDaiDetailDto getTrieuDaiBySlug(String slug) {
        TrieuDai td = trieuDaiRepository.findBySlug(slug)
                .orElseThrow(() -> new ResourceNotFoundException("Không tìm thấy triều đại: " + slug));
        return TrieuDaiDetailDto.from(
                td,
                relationRepository.getSuKienByTrieuDai(td.getId()),
                relationRepository.getNhanVatByTrieuDai(td.getId()),
                relationRepository.getChuDeByTrieuDai(td.getId())
        );
    }

    public List<SuKienDto> getSuKien(String keyword, Long thoiKyId, Long trieuDaiId, String loai, String chuDeSlug) {
        return relationRepository.searchSuKien(keyword, thoiKyId, trieuDaiId, loai, chuDeSlug);
    }

    public SuKienDetailDto getSuKienBySlug(String slug) {
        SuKien sk = suKienRepository.findBySlugAndTrangThai(slug, TRANG_THAI_CONG_KHAI)
                .orElseThrow(() -> new ResourceNotFoundException("Không tìm thấy sự kiện: " + slug));
        return SuKienDetailDto.from(
                sk,
                relationRepository.getNhanVatBySuKien(sk.getId()),
                relationRepository.getDiaDanhBySuKien(sk.getId()),
                relationRepository.getChuDeBySuKien(sk.getId()),
                relationRepository.getNguonSuLieuBySuKien(sk.getId())
        );
    }

    public List<NhanVatDto> getNhanVat(String keyword, String phanLoai, Long trieuDaiId) {
        return relationRepository.searchNhanVat(keyword, phanLoai, trieuDaiId);
    }

    public NhanVatDetailDto getNhanVatBySlug(String slug) {
        NhanVat nv = nhanVatRepository.findBySlugAndTrangThai(slug, TRANG_THAI_CONG_KHAI)
                .orElseThrow(() -> new ResourceNotFoundException("Không tìm thấy nhân vật: " + slug));
        return NhanVatDetailDto.from(
                nv,
                relationRepository.getSuKienByNhanVat(nv.getId()),
                relationRepository.getDiaDanhByNhanVat(nv.getId()),
                relationRepository.getTrieuDaiByNhanVat(nv.getId()),
                relationRepository.getQuanHeByNhanVat(nv.getId()),
                relationRepository.getChuDeByNhanVat(nv.getId())
        );
    }

    public List<DiaDanhDto> getDiaDanh(String keyword, String loai, String tinhThanh) {
        return relationRepository.searchDiaDanh(keyword, loai, tinhThanh);
    }

    public DiaDanhDetailDto getDiaDanhBySlug(String slug) {
        DiaDanh dd = diaDanhRepository.findBySlug(slug)
                .orElseThrow(() -> new ResourceNotFoundException("Không tìm thấy địa danh: " + slug));
        return DiaDanhDetailDto.from(
                dd,
                relationRepository.getTenLichSuByDiaDanh(dd.getId()),
                relationRepository.getSuKienByDiaDanh(dd.getId()),
                relationRepository.getNhanVatByDiaDanh(dd.getId()),
                relationRepository.getChuDeByDiaDanh(dd.getId())
        );
    }

    public List<ChuDeDto> getAllChuDe() {
        return relationRepository.getAllChuDe();
    }
}
