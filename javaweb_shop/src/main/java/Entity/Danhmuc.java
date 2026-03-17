package Entity;

public class Danhmuc {
	private int id_danhmuc;
	private String ten;

	public Danhmuc() {

	}


	public Danhmuc(int id_danhmuc, String ten) {

		this.id_danhmuc = id_danhmuc;
		this.ten = ten;
	}

	public Danhmuc(int id_danhmuc) {

		this.id_danhmuc = id_danhmuc;
	}

	public Danhmuc(String ten) {

		this.ten = ten;
	}

	public int getId_danhmuc() {
		return id_danhmuc;
	}

	public void setId_danhmuc(int id_danhmuc) {
		this.id_danhmuc = id_danhmuc;
	}

	public String getTen() {
		return ten;
	}

	public void setTen(String ten) {
		this.ten = ten;
	}

	@Override
	public String toString() {
		return "Danhmuc [id_danhmuc=" + id_danhmuc + ", ten=" + ten + "]";
	}

}
