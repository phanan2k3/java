package Model;
import java.sql.Date;

public class TiemChung {
	
	private String MaTC;
	private String MaKH;
	private String MaLieuVX;
	private Date NgayTiem;
	private Date NgayNhacHen;
	private String SucKhoeSauTiem;
	private String DanhGia;
	
	public TiemChung() {
		super();
	}

	public TiemChung(String maTC, String maKH, String maLieuVX, Date ngayTiem, Date ngayNhacHen, String sucKhoeSauTiem,
			String danhGia) {
		super();
		MaTC = maTC;
		MaKH = maKH;
		MaLieuVX = maLieuVX;
		NgayTiem = ngayTiem;
		NgayNhacHen = ngayNhacHen;
		SucKhoeSauTiem = sucKhoeSauTiem;
		DanhGia = danhGia;
	}

	public String getMaTC() {
		return MaTC;
	}

	public void setMaTC(String maTC) {
		MaTC = maTC;
	}

	public String getMaKH() {
		return MaKH;
	}

	public void setMaKH(String maKH) {
		MaKH = maKH;
	}

	public String getMaLieuVX() {
		return MaLieuVX;
	}

	public void setMaLieuVX(String maLieuVX) {
		MaLieuVX = maLieuVX;
	}

	public Date getNgayTiem() {
		return NgayTiem;
	}

	public void setNgayTiem(Date ngayTiem) {
		NgayTiem = ngayTiem;
	}

	public Date getNgayNhacHen() {
		return NgayNhacHen;
	}

	public void setNgayNhacHen(Date ngayNhacHen) {
		NgayNhacHen = ngayNhacHen;
	}

	public String getSucKhoeSauTiem() {
		return SucKhoeSauTiem;
	}

	public void setSucKhoeSauTiem(String sucKhoeSauTiem) {
		SucKhoeSauTiem = sucKhoeSauTiem;
	}

	public String getDanhGia() {
		return DanhGia;
	}

	public void setDanhGia(String danhGia) {
		DanhGia = danhGia;
	}

	@Override
	public String toString() {
		return "TiemChung [MaTC=" + MaTC + ", MaKH=" + MaKH + ", MaLieuVX=" + MaLieuVX + ", NgayTiem=" + NgayTiem
				+ ", NgayNhacHen=" + NgayNhacHen + ", SucKhoeSauTiem=" + SucKhoeSauTiem + ", DanhGia=" + DanhGia + "]";
	}
	
	

}
