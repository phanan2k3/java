package Model;

import java.sql.Date;
public class LieuVacXin {
	
	private String MaLieuVX;
	private String SoLo;
	private String MaLoaiVX;
	private Date NgaySanXuat;
	private Date NgayNhap;
	private Date NgayHetHan;
	public LieuVacXin() {
		super();
	}
	public LieuVacXin(String maLieuVX, String soLo, String maLoaiVX, Date ngaySanXuat, Date ngayNhap, Date ngayHetHan) {
		super();
		MaLieuVX = maLieuVX;
		SoLo = soLo;
		MaLoaiVX = maLoaiVX;
		NgaySanXuat = ngaySanXuat;
		NgayNhap = ngayNhap;
		NgayHetHan = ngayHetHan;
	}
	public String getMaLieuVX() {
		return MaLieuVX;
	}
	public void setMaLieuVX(String maLieuVX) {
		MaLieuVX = maLieuVX;
	}
	public String getSoLo() {
		return SoLo;
	}
	public void setSoLo(String soLo) {
		SoLo = soLo;
	}
	public String getMaLoaiVX() {
		return MaLoaiVX;
	}
	public void setMaLoaiVX(String maLoaiVX) {
		MaLoaiVX = maLoaiVX;
	}
	public Date getNgaySanXuat() {
		return NgaySanXuat;
	}
	public void setNgaySanXuat(Date ngaySanXuat) {
		NgaySanXuat = ngaySanXuat;
	}
	public Date getNgayNhap() {
		return NgayNhap;
	}
	public void setNgayNhap(Date ngayNhap) {
		NgayNhap = ngayNhap;
	}
	public Date getNgayHetHan() {
		return NgayHetHan;
	}
	public void setNgayHetHan(Date ngayHetHan) {
		NgayHetHan = ngayHetHan;
	}
	@Override
	public String toString() {
		return "LieuVacXin [MaLieuVX=" + MaLieuVX + ", SoLo=" + SoLo + ", MaLoaiVX=" + MaLoaiVX + ", NgaySanXuat="
				+ NgaySanXuat + ", NgayNhap=" + NgayNhap + ", NgayHetHan=" + NgayHetHan + "]";
	}
	
	
	
}
