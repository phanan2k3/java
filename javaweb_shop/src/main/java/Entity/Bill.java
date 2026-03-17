package Entity;

public class Bill {
	

	    private int id_bill;
	    private String ten,diachi,sdt,pttt,nagydathang;
	    private int tongbill,soluong,id_user,idsp;
	    private String trangthai;
	    public Bill()
	    {
	    	
	    }
		public Bill(int id_bill) {

			this.id_bill = id_bill;
		}
		
		public Bill(int id_bill, String trangthai) {
			
			this.id_bill = id_bill;
			this.trangthai = trangthai;
		}
		public Bill(String ten, String diachi, String sdt, String pttt, String nagydathang, int tongbill, int soluong,
				int id_user, int idsp) {

			this.ten = ten;
			this.diachi = diachi;
			this.sdt = sdt;
			this.pttt = pttt;
			this.nagydathang = nagydathang;
			this.tongbill = tongbill;
			this.soluong = soluong;
			this.id_user = id_user;
			this.idsp = idsp;
		}
		public Bill(String ten, String diachi, String sdt, String pttt, String nagydathang, int tongbill, int soluong,
				int id_user) {
	
			this.ten = ten;
			this.diachi = diachi;
			this.sdt = sdt;
			this.pttt = pttt;
			this.nagydathang = nagydathang;
			this.tongbill = tongbill;
			this.soluong = soluong;
			this.id_user = id_user;
		}
		public Bill(String ten, String diachi, String sdt, String pttt, String nagydathang, int tongbill) {
		
			this.ten = ten;
			this.diachi = diachi;
			this.sdt = sdt;
			this.pttt = pttt;
			this.nagydathang = nagydathang;
			this.tongbill = tongbill;
		}
		public Bill(int id_bill, String ten, String diachi, String sdt, String pttt, String nagydathang, int tongbill,
				int id_user) {

			this.id_bill = id_bill;
			this.ten = ten;
			this.diachi = diachi;
			this.sdt = sdt;
			this.pttt = pttt;
			this.nagydathang = nagydathang;
			this.tongbill = tongbill;
			this.id_user = id_user;
		}
		
		public Bill(int id_bill, String ten, String diachi, String sdt, String pttt, String nagydathang, int tongbill,
				int soluong, int id_user, int idsp, String trangthai) {
		
			this.id_bill = id_bill;
			this.ten = ten;
			this.diachi = diachi;
			this.sdt = sdt;
			this.pttt = pttt;
			this.nagydathang = nagydathang;
			this.tongbill = tongbill;
			this.soluong = soluong;
			this.id_user = id_user;
			this.idsp = idsp;
			this.trangthai = trangthai;
		}
		public Bill(String ten, String diachi, String sdt, String pttt, String nagydathang,int soluong, int tongbill, 
				int id_user, String trangthai) {
			
			this.ten = ten;
			this.diachi = diachi;
			this.sdt = sdt;
			this.pttt = pttt;
			this.nagydathang = nagydathang;
			this.tongbill = tongbill;
			this.soluong = soluong;
			this.id_user = id_user;
			this.idsp = idsp;
			this.trangthai = trangthai;
		}
		public Bill(String ten, String diachi, String sdt, String pttt, String nagydathang, int tongbill, int id_user) {
			
			this.ten = ten;
			this.diachi = diachi;
			this.sdt = sdt;
			this.pttt = pttt;
			this.nagydathang = nagydathang;
			this.tongbill = tongbill;
			this.id_user = id_user;
		}
		public int getId_bill() {
			return id_bill;
		}
		public void setId_bill(int id_bill) {
			this.id_bill = id_bill;
		}
		public String getTen() {
			return ten;
		}
		public void setTen(String ten) {
			this.ten = ten;
		}
		public String getDiachi() {
			return diachi;
		}
		
		public String getTrangthai() {
			return trangthai;
		}
		public void setTrangthai(String trangthai) {
			this.trangthai = trangthai;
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
		public String getPttt() {
			return pttt;
		}
		public void setPttt(String pttt) {
			this.pttt = pttt;
		}
		public String getNagydathang() {
			return nagydathang;
		}
		public void setNagydathang(String nagydathang) {
			this.nagydathang = nagydathang;
		}
		public int getTongbill() {
			return tongbill;
		}
		public void setTongbill(int tongbill) {
			this.tongbill = tongbill;
		}
		public int getId_user() {
			return id_user;
		}
		public void setId_user(int id_user) {
			this.id_user = id_user;
		}
		
		
		public int getSoluong() {
			return soluong;
		}
		public void setSoluong(int soluong) {
			this.soluong = soluong;
		}
		public int getIdsp() {
			return idsp;
		}
		public void setIdsp(int idsp) {
			this.idsp = idsp;
		}
		@Override
		public String toString() {
			return "Bill [id_bill=" + id_bill + ", ten=" + ten + ", diachi=" + diachi + ", sdt=" + sdt + ", pttt="
					+ pttt + ", nagydathang=" + nagydathang + ", tongbill=" + tongbill + ", soluong=" + soluong
					+ ", id_user=" + id_user + ", idsp=" + idsp + "]";
		}
		
}
