package Controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Date;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Dao.DaoTiemChung;
import Dao.DaoKhachHang;
import Model.KhachHang;

import java.sql.Date;

/**
 * Servlet implementation class themthongtinkh
 */
@WebServlet("/themthongtinkh")
public class themthongtinkh extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public themthongtinkh() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.setContentType("text/html;charset=UTF-8");
		PrintWriter out = response.getWriter();

		// Lấy dữ liệu từ form
		String maKh = request.getParameter("MaKH");
		String cmnd = request.getParameter("cmnd");
		String hoten = request.getParameter("hoten");
		
		String email = request.getParameter("email");
		String sodt = request.getParameter("sodt");
		String diachi = request.getParameter("diachi");
		String maTiemChung = request.getParameter("MaTiemChung");
		String maLieuVX = request.getParameter("maLieuVX");
		String suckhoesautiem = request.getParameter("SucKhoeSauTiem");
		String danhgia = request.getParameter("DanhGia");

		String thanhcong = "";
		// kiểm tra số chứng minh nhân dân k rỗng
		if (cmnd.trim().isEmpty()) {

			request.setAttribute("loicmnd", "Bạn Phải Nhập Chứng Minh Nhân Dân");

		}
		// kiểm tra cmnd có số
		if (!cmnd.matches("\\d+")) {
			request.setAttribute("loicmndnhapchu", "Số CMND  chỉ chứa ký tự số.");

		}
		// kiểm tra cmnd đủ 12 chữ số
		if (cmnd.trim().length() != 12) {

			request.setAttribute("loicmndnhap12", "Số CMND phải có đủ 12 chữ số ");

		}
		// kiểm tra tên k rỗng
		if (hoten.trim().isEmpty()) {

			request.setAttribute("loiten", "Bạn Phải Nhập Tên Nhé");

		}
		// Kiểm tra xem tên có chứa ký tự số hay không
		if (hoten.matches(".*\\d.*")) {

			request.setAttribute("loitenchuaso", "Bạn Không Được Nhập Ký Tự Số");

		}
		// bắt lỗi email trống
		if (email.trim().isEmpty()) {

			request.setAttribute("loiemailtrong", "Bạn Phải Nhập Email Nhé<br>");

		}
		// bắt lỗi email nhập k đúng
		if (!email.matches("^[A-Za-z0-9+_.-]+@(.+\\.)+com$")) {
			request.setAttribute("loiemail", "Bạn Nhập Không Đúng Ký Tự Email<br>");
		}
		// bắt lỗi sdt trống
		if (sodt.trim().isEmpty()) {

			request.setAttribute("loisodthtrong", "Bạn Không Được Bỏ Trống Số Điện Thoại Nhé<br>");

		}
		// bắt lỗi điện thoại nhập k đủ 10 số
		if (!sodt.matches("\\d{10}")) {
			request.setAttribute("loisodth", "Bạn Nhập Đủ 10 Ký Tự Số <br>");

		}
		// bắt lỗi địa chỉ trống
		if (diachi.trim().isEmpty()) {

			request.setAttribute("loidiachibotrong", "Bạn Không Được Bỏ Trống Địa Chỉ Nhé<br>");

		}
		// bắt lỗi địa chỉ có số
		if (diachi.matches(".*\\d.*")) {

			request.setAttribute("loidiachicoso", "Bạn Nhập Không Đúng Ký Tự Nhé <br>");

		}
		// bắt lỗi k nhập mã trường
		if (maKh.trim().isEmpty()) {

			request.setAttribute("loimanganh", "Bạn Phải Chọn Mã Trường");

		}
		// bắt lỗi k nhập mã Ngành
		if (maKh.trim().isEmpty()) {

			request.setAttribute("loimatruong", "Bạn Phải Chọn Mã Ngành");

		}
		DaoKhachHang daosinhvien = new DaoKhachHang();
		KhachHang KH = new KhachHang(maKh,cmnd, hoten, email, sodt, diachi, maTiemChung, maLieuVX, suckhoesautiem, danhgia );
		boolean kqsv = daosinhvien.insert(KH);
		// thêm tốt nghiệp
		if (kqsv == true) {
			DaoTotNghiep daototnghiep = new DaoTotNghiep();
			TotNghiep totnghiep = new TotNghiep(cmnd, matruong, manganh, hetotnghiep, Date.valueOf(ngaytn), loaitotnghiep);
			boolean kqtn = daototnghiep.insert(totnghiep);
			thanhcong += "Bạn Đã Thêm Thành Công";
			request.setAttribute("thongbao", thanhcong);
//			System.out.println("Bạn Đã Thêm Thành Công");
		}
		request.setAttribute("giatricmnd", cmnd);
		request.setAttribute("giatriten", hoten);
		request.setAttribute("giatriemail", email);
		request.setAttribute("giatrisodt", sodt);
		request.setAttribute("giatridiachi", diachi);
		request.setAttribute("giatrimatruong", matruong);
		request.getRequestDispatcher("index.jsp").forward(request, response);
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
