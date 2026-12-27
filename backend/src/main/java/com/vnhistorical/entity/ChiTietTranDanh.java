package com.vnhistorical.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.MapsId;
import jakarta.persistence.OneToOne;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.OffsetDateTime;

@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "tb_chi_tiet_tran_danh")
public class ChiTietTranDanh {

    @Id
    @Column(name = "su_kien_id")
    private Long suKienId;

    @OneToOne(fetch = FetchType.LAZY)
    @MapsId
    @JoinColumn(name = "su_kien_id")
    private SuKien suKien;

    @Column(name = "phe_ta", length = 255)
    private String pheTa;

    @Column(name = "phe_dich", length = 255)
    private String pheDich;

    @Column(name = "luc_luong_ta", columnDefinition = "TEXT")
    private String lucLuongTa;

    @Column(name = "luc_luong_dich", columnDefinition = "TEXT")
    private String lucLuongDich;

    @Column(name = "ket_qua", length = 40)
    private String ketQua;

    @Column(name = "chien_thuat", columnDefinition = "TEXT")
    private String chienThuat;

    @Column(name = "dien_bien", columnDefinition = "TEXT")
    private String dienBien;

    @Column(name = "ngay_tao", nullable = false, insertable = false, updatable = false)
    private OffsetDateTime ngayTao;

    @Column(name = "ngay_cap_nhat", nullable = false, insertable = false, updatable = false)
    private OffsetDateTime ngayCapNhat;
}
