package Model;

public class LoaiVacXin {
	private String MaLoaiVX;
	private String TenLoaiVX;
	private String NuocSX;
	private int SoNgayTiemNhac;
	public LoaiVacXin() {
		super();
	}
	public LoaiVacXin(String maLoaiVX, String tenLoaiVX, String nuocSX, int soNgayTiemNhac) {
		super();
		MaLoaiVX = maLoaiVX;
		TenLoaiVX = tenLoaiVX;
		NuocSX = nuocSX;
		SoNgayTiemNhac = soNgayTiemNhac;
	}
	public String getMaLoaiVX() {
		return MaLoaiVX;
	}
	public void setMaLoaiVX(String maLoaiVX) {
		MaLoaiVX = maLoaiVX;
	}
	public String getTenLoaiVX() {
		return TenLoaiVX;
	}
	public void setTenLoaiVX(String tenLoaiVX) {
		TenLoaiVX = tenLoaiVX;
	}
	public String getNuocSX() {
		return NuocSX;
	}
	public void setNuocSX(String nuocSX) {
		NuocSX = nuocSX;
	}
	public int getSoNgayTiemNhac() {
		return SoNgayTiemNhac;
	}
	public void setSoNgayTiemNhac(int soNgayTiemNhac) {
		SoNgayTiemNhac = soNgayTiemNhac;
	}
	@Override
	public String toString() {
		return "LoaiVacXin [MaLoaiVX=" + MaLoaiVX + ", TenLoaiVX=" + TenLoaiVX + ", NuocSX=" + NuocSX
				+ ", SoNgayTiemNhac=" + SoNgayTiemNhac + "]";
	}
	
	
}
