package Entity;

import java.sql.Date;

public class User {
	private int id_user;
	private String ten, diachi, sdt, email, password;
	private Date ngaysinh;
	private int role;

	public User() {

	}

	public User(int id_user) {

		this.id_user = id_user;
	}



	public User(String ten, String diachi, String sdt, String email, String password, Date ngaysinh) {

		this.ten = ten;
		this.diachi = diachi;
		this.sdt = sdt;
		this.email = email;
		this.password = password;
		this.ngaysinh = ngaysinh;
	}

	public User(int id_user, String ten, String diachi, String sdt, String email, String password, Date ngaysinh) {

		this.id_user = id_user;
		this.ten = ten;
		this.diachi = diachi;
		this.sdt = sdt;
		this.email = email;
		this.password = password;
		this.ngaysinh = ngaysinh;
	}

	public User(int id_user, String ten, String diachi, String sdt, String email, String password, Date ngaysinh,
			int role) {

		this.id_user = id_user;
		this.ten = ten;
		this.diachi = diachi;
		this.sdt = sdt;
		this.email = email;
		this.password = password;
		this.ngaysinh = ngaysinh;
		this.role = role;
	}

	public User( String ten, String diachi, String sdt, String email, String password, Date ngaysinh,
			int role) {

	
		this.ten = ten;
		this.diachi = diachi;
		this.sdt = sdt;
		this.email = email;
		this.password = password;
		this.ngaysinh = ngaysinh;
		this.role = role;
	}

	public int getRole() {
		return role;
	}

	public void setRole(int role) {
		this.role = role;
	}

	public Date getNgaysinh() {
		return ngaysinh;
	}

	public void setNgaysinh(Date ngaysinh) {
		this.ngaysinh = ngaysinh;
	}

	public int getId_user() {
		return id_user;
	}

	public void setId_user(int id_user) {
		this.id_user = id_user;
	}

	public String getten() {
		return ten;
	}

	public void setten(String ten) {
		this.ten = ten;
	}

	public String getDiachi() {
		return diachi;
	}

	public void setDiachi(String diachi) {
		this.diachi = diachi;
	}

	public String getSdt() {
		return sdt;
	}

	public void setSdt(String sdt) {
		this.sdt = sdt;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	@Override
	public String toString() {
		return "User [id_user=" + id_user + ", ten=" + ten + ", diachi=" + diachi + ", sdt=" + sdt + ", email=" + email
				+ ", password=" + password + ", ngaysinh=" + ngaysinh + "]";
	}

}
