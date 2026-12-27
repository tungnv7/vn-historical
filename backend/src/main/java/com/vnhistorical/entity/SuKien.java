package com.vnhistorical.entity;

import jakarta.persistence.CascadeType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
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
@Table(name = "tb_su_kien")
public class SuKien {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "thoi_ky_id", nullable = false)
    private ThoiKy thoiKy;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "trieu_dai_id")
    private TrieuDai trieuDai;

    @Column(name = "ten_su_kien", nullable = false, length = 255)
    private String tenSuKien;

    @Column(nullable = false, unique = true, length = 280)
    private String slug;

    @Column(name = "loai_su_kien", nullable = false, length = 40)
    private String loaiSuKien;

    @Column(name = "nam_bat_dau", nullable = false)
    private Integer namBatDau;

    @Column(name = "thang_bat_dau")
    private Short thangBatDau;

    @Column(name = "ngay_bat_dau")
    private Short ngayBatDau;

    @Column(name = "nam_ket_thuc")
    private Integer namKetThuc;

    @Column(name = "thang_ket_thuc")
    private Short thangKetThuc;

    @Column(name = "ngay_ket_thuc")
    private Short ngayKetThuc;

    @Column(name = "moc_thoi_gian_uoc_luong", nullable = false)
    private Boolean mocThoiGianUocLuong = false;

    @Column(name = "tom_tat", columnDefinition = "TEXT")
    private String tomTat;

    @Column(name = "noi_dung", columnDefinition = "TEXT")
    private String noiDung;

    @Column(name = "y_nghia_lich_su", columnDefinition = "TEXT")
    private String yNghiaLichSu;

    @Column(name = "anh_dai_dien", length = 500)
    private String anhDaiDien;

    @Column(name = "trang_thai", nullable = false, length = 20)
    private String trangThai = "CONG_KHAI";

    @OneToOne(mappedBy = "suKien", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private ChiTietTranDanh chiTietTranDanh;

    @Column(name = "ngay_tao", nullable = false, insertable = false, updatable = false)
    private OffsetDateTime ngayTao;

    @Column(name = "ngay_cap_nhat", nullable = false, insertable = false, updatable = false)
    private OffsetDateTime ngayCapNhat;
}
