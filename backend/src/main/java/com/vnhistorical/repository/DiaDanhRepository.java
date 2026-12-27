package com.vnhistorical.repository;

import com.vnhistorical.entity.DiaDanh;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface DiaDanhRepository extends JpaRepository<DiaDanh, Long> {

    List<DiaDanh> findAllByOrderByTenDiaDanhAsc();

    @Query(value = """
            SELECT * FROM tb_dia_danh
            WHERE fn_chuan_hoa_tim_kiem(ten_dia_danh) LIKE CONCAT('%', fn_chuan_hoa_tim_kiem(:keyword), '%')
            ORDER BY ten_dia_danh ASC
            """, nativeQuery = true)
    List<DiaDanh> searchByKeyword(@Param("keyword") String keyword);

    Optional<DiaDanh> findBySlug(String slug);
}
