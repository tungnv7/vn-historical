package com.vnhistorical.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.OffsetDateTime;

@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "tb_thoi_ky")
public class ThoiKy {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "ten_thoi_ky", nullable = false, length = 150)
    private String tenThoiKy;

    @Column(nullable = false, unique = true, length = 180)
    private String slug;

    @Column(name = "nam_bat_dau", nullable = false)
    private Integer namBatDau;

    @Column(name = "nam_ket_thuc")
    private Integer namKetThuc;

    @Column(name = "tom_tat", columnDefinition = "TEXT")
    private String tomTat;

    @Column(name = "mo_ta", columnDefinition = "TEXT")
    private String moTa;

    @Column(name = "thu_tu_hien_thi", nullable = false)
    private Integer thuTuHienThi = 0;

    @Column(name = "ngay_tao", nullable = false, insertable = false, updatable = false)
    private OffsetDateTime ngayTao;

    @Column(name = "ngay_cap_nhat", nullable = false, insertable = false, updatable = false)
    private OffsetDateTime ngayCapNhat;
}
