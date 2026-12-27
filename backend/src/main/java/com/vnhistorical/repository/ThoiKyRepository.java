package com.vnhistorical.repository;

import com.vnhistorical.entity.ThoiKy;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface ThoiKyRepository extends JpaRepository<ThoiKy, Long> {
    List<ThoiKy> findAllByOrderByThuTuHienThiAscNamBatDauAsc();
    Optional<ThoiKy> findBySlug(String slug);
}
