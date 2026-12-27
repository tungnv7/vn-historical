package com.vnhistorical.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.OffsetDateTime;

@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "tb_trieu_dai")
public class TrieuDai {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "thoi_ky_id", nullable = false)
    private ThoiKy thoiKy;

    @Column(name = "ten_trieu_dai", nullable = false, length = 150)
    private String tenTrieuDai;

    @Column(nullable = false, unique = true, length = 180)
    private String slug;

    @Column(name = "kinh_do", length = 150)
    private String kinhDo;

    @Column(name = "nguoi_sang_lap", length = 150)
    private String nguoiSangLap;

    @Column(name = "nam_bat_dau", nullable = false)
    private Integer namBatDau;

    @Column(name = "nam_ket_thuc")
    private Integer namKetThuc;

    @Column(name = "tom_tat", columnDefinition = "TEXT")
    private String tomTat;

    @Column(name = "mo_ta", columnDefinition = "TEXT")
    private String moTa;

    @Column(name = "anh_dai_dien", length = 500)
    private String anhDaiDien;

    @Column(name = "ngay_tao", nullable = false, insertable = false, updatable = false)
    private OffsetDateTime ngayTao;

    @Column(name = "ngay_cap_nhat", nullable = false, insertable = false, updatable = false)
    private OffsetDateTime ngayCapNhat;
}
