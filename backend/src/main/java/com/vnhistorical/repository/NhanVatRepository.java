package com.vnhistorical.repository;

import com.vnhistorical.entity.NhanVat;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface NhanVatRepository extends JpaRepository<NhanVat, Long> {

    List<NhanVat> findByTrangThaiOrderByNamSinhAscHoTenAsc(String trangThai);

    @Query(value = """
            SELECT * FROM tb_nhan_vat
            WHERE trang_thai = 'CONG_KHAI'
              AND fn_chuan_hoa_tim_kiem(ho_ten) LIKE CONCAT('%', fn_chuan_hoa_tim_kiem(:keyword), '%')
            ORDER BY nam_sinh ASC NULLS LAST, ho_ten ASC
            """, nativeQuery = true)
    List<NhanVat> searchPublicByKeyword(@Param("keyword") String keyword);

    Optional<NhanVat> findBySlugAndTrangThai(String slug, String trangThai);
}
