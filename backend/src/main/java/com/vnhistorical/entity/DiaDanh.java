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

import java.math.BigDecimal;
import java.time.OffsetDateTime;

@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "tb_dia_danh")
public class DiaDanh {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "ten_dia_danh", nullable = false, length = 180)
    private String tenDiaDanh;

    @Column(nullable = false, unique = true, length = 200)
    private String slug;

    @Column(name = "ten_co", columnDefinition = "TEXT")
    private String tenCo;

    @Column(name = "loai_dia_danh", length = 30)
    private String loaiDiaDanh;

    @Column(name = "tinh_thanh", length = 100)
    private String tinhThanh;

    @Column(name = "dia_chi", length = 300)
    private String diaChi;

    @Column(name = "vi_do", precision = 9, scale = 6)
    private BigDecimal viDo;

    @Column(name = "kinh_do", precision = 9, scale = 6)
    private BigDecimal kinhDo;

    @Column(name = "mo_ta", columnDefinition = "TEXT")
    private String moTa;

    @Column(name = "anh_dai_dien", length = 500)
    private String anhDaiDien;

    @Column(name = "ngay_tao", nullable = false, insertable = false, updatable = false)
    private OffsetDateTime ngayTao;

    @Column(name = "ngay_cap_nhat", nullable = false, insertable = false, updatable = false)
    private OffsetDateTime ngayCapNhat;
}
