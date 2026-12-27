package com.vnhistorical.repository;

import com.vnhistorical.entity.SuKien;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface SuKienRepository extends JpaRepository<SuKien, Long> {

    @EntityGraph(attributePaths = {"thoiKy", "trieuDai", "chiTietTranDanh"})
    List<SuKien> findByTrangThaiOrderByNamBatDauAscThangBatDauAscNgayBatDauAsc(String trangThai);

    @Query(value = """
            SELECT * FROM tb_su_kien
            WHERE trang_thai = 'CONG_KHAI'
              AND fn_chuan_hoa_tim_kiem(ten_su_kien) LIKE CONCAT('%', fn_chuan_hoa_tim_kiem(:keyword), '%')
            ORDER BY nam_bat_dau ASC, thang_bat_dau ASC NULLS LAST, ngay_bat_dau ASC NULLS LAST
            """, nativeQuery = true)
    List<SuKien> searchPublicByKeyword(@Param("keyword") String keyword);

    @EntityGraph(attributePaths = {"thoiKy", "trieuDai", "chiTietTranDanh"})
    Optional<SuKien> findBySlugAndTrangThai(String slug, String trangThai);
}
