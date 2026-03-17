package Entity;

public class sanpham {
	private int id_sanpham;
	private String ten;
	private int gia;
	private String img;
	private String mota;
	private int id_danhmuc;
    private Danhmuc danhmuc;
	public sanpham() {

	}


	public sanpham(String ten, int gia, String img) {
		
		this.ten = ten;
		this.gia = gia;
		this.img = img;
	}


	public sanpham(int id_sanpham, String ten, int gia, String img) {

		this.id_sanpham = id_sanpham;
		this.ten = ten;
		this.gia = gia;
		this.img = img;
	}


	public sanpham(int id_sanpham, String ten, int gia, String img, int id_danhmuc) {

		this.id_sanpham = id_sanpham;
		this.ten = ten;
		this.gia = gia;
		this.img = img;
		this.id_danhmuc = id_danhmuc;
	}


	public sanpham(int id_sanpham, String ten, int gia, String img, String mota, int id_danhmuc) {

		this.id_sanpham = id_sanpham;
		this.ten = ten;
		this.gia = gia;
		this.img = img;
		this.mota = mota;
		this.id_danhmuc = id_danhmuc;
	}

	public sanpham(String ten, int gia, String img, String mota, int id_danhmuc) {

		this.ten = ten;
		this.gia = gia;
		this.img = img;
		this.mota = mota;
		this.id_danhmuc = id_danhmuc;
	}

	public sanpham(int id_sanpham, String ten, int gia, String img, String mota, int id_danhmuc, Danhmuc danhmuc) {
		
		this.id_sanpham = id_sanpham;
		this.ten = ten;
		this.gia = gia;
		this.img = img;
		this.mota = mota;
		this.id_danhmuc = id_danhmuc;
		this.danhmuc = danhmuc;
	}


	public Danhmuc getDanhmuc() {
		return danhmuc;
	}


	public void setDanhmuc(Danhmuc danhmuc) {
		this.danhmuc = danhmuc;
	}


	public sanpham(int id_sanpham) {
	
		this.id_sanpham = id_sanpham;
	}

	public int getId_sanpham() {
		return id_sanpham;
	}

	public void setId_sanpham(int id_sanpham) {
		this.id_sanpham = id_sanpham;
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

	public String getImg() {
		return img;
	}

	public void setImg(String img) {
		this.img = img;
	}

	public String getMota() {
		return mota;
	}

	public void setMota(String mota) {
		this.mota = mota;
	}

	public int getId_danhmuc() {
		return id_danhmuc;
	}

	public void setId_danhmuc(int id_danhmuc) {
		this.id_danhmuc = id_danhmuc;
	}

	@Override
	public String toString() {
		return "sanpham [id_sanpham=" + id_sanpham + ", ten=" + ten + ", gia=" + gia + ", img=" + img + ", mota=" + mota
				+ ", id_danhmuc=" + id_danhmuc + "]";
	}

}