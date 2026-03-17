package Model;

import java.sql.Date;

public class KhachHang {
	
	private String MaKH;
	private String HoTen;
	private Date NgaySinh;
	private String CMND;
	private int SoDienThoai;
	private String DiaChi;
	private String Email;
	
	
	
	public KhachHang() {
		super();
	}



	public KhachHang(String maKH, String hoTen, Date ngaySinh, String cMND, int soDienThoai, String diaChi,
			String email) {
		super();
		MaKH = maKH;
		HoTen = hoTen;
		NgaySinh = ngaySinh;
		CMND = cMND;
		SoDienThoai = soDienThoai;
		DiaChi = diaChi;
		Email = email;
	}



	public String getMaKH() {
		return MaKH;
	}



	public void setMaKH(String maKH) {
		MaKH = maKH;
	}



	public String getHoTen() {
		return HoTen;
	}



	public void setHoTen(String hoTen) {
		HoTen = hoTen;
	}



	public Date getNgaySinh() {
		return NgaySinh;
	}



	public void setNgaySinh(Date ngaySinh) {
		NgaySinh = ngaySinh;
	}



	public String getCMND() {
		return CMND;
	}



	public void setCMND(String cMND) {
		CMND = cMND;
	}



	public int getSoDienThoai() {
		return SoDienThoai;
	}



	public void setSoDienThoai(int soDienThoai) {
		SoDienThoai = soDienThoai;
	}



	public String getDiaChi() {
		return DiaChi;
	}



	public void setDiaChi(String diaChi) {
		DiaChi = diaChi;
	}



	public String getEmail() {
		return Email;
	}



	public void setEmail(String email) {
		Email = email;
	}



	@Override
	public String toString() {
		return "KhachHang [MaKH=" + MaKH + ", HoTen=" + HoTen + ", NgaySinh=" + NgaySinh + ", CMND=" + CMND
				+ ", SoDienThoai=" + SoDienThoai + ", DiaChi=" + DiaChi + ", Email=" + Email + "]";
	}
	
	
	

}
