package com.vnhistorical.repository;

import com.vnhistorical.entity.TrieuDai;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface TrieuDaiRepository extends JpaRepository<TrieuDai, Long> {
    List<TrieuDai> findAllByOrderByNamBatDauAsc();
    List<TrieuDai> findByThoiKyIdOrderByNamBatDauAsc(Long thoiKyId);
    Optional<TrieuDai> findBySlug(String slug);
}
