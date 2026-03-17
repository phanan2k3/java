package Entity;

public class Cart {
	private int id_cart;
	private int id_user;
	private int id_sanpham;
	private String img, ten;
	private int soluong;
	private int gia, tong;
	private int id_bill;

	public Cart() {

	}

	public Cart(int id_user, int id_sanpham, String img, String ten, int soluong, int gia, int tong) {

		this.id_user = id_user;
		this.id_sanpham = id_sanpham;
		this.img = img;
		this.ten = ten;
		this.soluong = soluong;
		this.gia = gia;
		this.tong = tong;
		
	}
	
	public Cart(int id_sanpham, String img, String ten, int soluong, int gia, int tong) {
		
		this.id_sanpham = id_sanpham;
		this.img = img;
		this.ten = ten;
		this.soluong = soluong;
		this.gia = gia;
		this.tong = tong;
	}

	public Cart(int id_user, int id_sanpham, String img, String ten, int soluong, int gia, int tong,int id_bill) {

		this.id_user = id_user;
		this.id_sanpham = id_sanpham;
		this.img = img;
		this.ten = ten;
		this.soluong = soluong;
		this.gia = gia;
		this.tong = tong;
		this.id_bill = id_bill;
	}
	public Cart(int soluong, int id_cart) {
		this.soluong = soluong;
		this.id_cart = id_cart;

	}

	public Cart(int id_cart, int id_user, int id_sanpham, String img, String ten, int soluong, int gia, int tong) {

		this.id_cart = id_cart;
		this.id_user = id_user;
		this.id_sanpham = id_sanpham;
		this.img = img;
		this.ten = ten;
		this.soluong = soluong;
		this.gia = gia;
		this.tong = tong;
	}

	public Cart(int id_cart) {

		this.id_cart = id_cart;
	}

	public int getId_bill() {
		return id_bill;
	}

	public void setId_bill(int id_bill) {
		this.id_bill = id_bill;
	}

	public int getSoluong() {
		return soluong;
	}

	public void setSoluong(int soluong) {
		this.soluong = soluong;
	}

	public int getId_cart() {
		return id_cart;
	}

	public void setId_cart(int id_cart) {
		this.id_cart = id_cart;
	}

	public int getId_user() {
		return id_user;
	}

	public void setId_user(int id_user) {
		this.id_user = id_user;
	}

	public int getId_sanpham() {
		return id_sanpham;
	}

	public void setId_sanpham(int id_sanpham) {
		this.id_sanpham = id_sanpham;
	}

	public String getImg() {
		return img;
	}

	public void setImg(String img) {
		this.img = img;
	}

	public String getTen() {
		return ten;
	}

	public void setTen(String ten) {
		this.ten = ten;
	}

	public int getGia() {
		return gia;
	}

	public void setGia(int gia) {
		this.gia = gia;
	}

	public int getTong() {
		return tong;
	}

	public void setTong(int tong) {
		this.tong = tong;
	}

	@Override
	public String toString() {
		return "Cart [id_cart=" + id_cart + ", id_user=" + id_user + ", id_sanpham=" + id_sanpham + ", img=" + img
				+ ", ten=" + ten + ", soluong=" + soluong + ", gia=" + gia + ", tong=" + tong + ", id_bill=" + id_bill
				+ "]";
	}

	

}
