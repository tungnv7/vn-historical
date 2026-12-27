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
@Table(name = "tb_nhan_vat")
public class NhanVat {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "ho_ten", nullable = false, length = 180)
    private String hoTen;

    @Column(nullable = false, unique = true, length = 200)
    private String slug;

    @Column(name = "ten_khac", columnDefinition = "TEXT")
    private String tenKhac;

    @Column(name = "nam_sinh")
    private Integer namSinh;

    @Column(name = "nam_mat")
    private Integer namMat;

    @Column(name = "nam_sinh_uoc_luong", nullable = false)
    private Boolean namSinhUocLuong = false;

    @Column(name = "nam_mat_uoc_luong", nullable = false)
    private Boolean namMatUocLuong = false;

    @Column(name = "phan_loai", length = 40)
    private String phanLoai;

    @Column(name = "tieu_su", columnDefinition = "TEXT")
    private String tieuSu;

    @Column(name = "dong_gop", columnDefinition = "TEXT")
    private String dongGop;

    @Column(name = "anh_chan_dung", length = 500)
    private String anhChanDung;

    @Column(name = "trang_thai", nullable = false, length = 20)
    private String trangThai = "CONG_KHAI";

    @Column(name = "ngay_tao", nullable = false, insertable = false, updatable = false)
    private OffsetDateTime ngayTao;

    @Column(name = "ngay_cap_nhat", nullable = false, insertable = false, updatable = false)
    private OffsetDateTime ngayCapNhat;
}
