package ControllerLogin;

import java.io.IOException;
import java.sql.Date;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Dao.DAOUser;
import Entity.User;

/**
 * Servlet implementation class dangky
 */
@WebServlet("/website/dangky")
public class dangky extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public dangky() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String ten = request.getParameter("ten");
		String diachi = request.getParameter("diachi");
		String sdt = request.getParameter("sdt");
		String email = request.getParameter("email");
		String password = request.getParameter("matkhau");
		String ngaysinh = request.getParameter("ngaysinh");
		String matkhaunhaplai = request.getParameter("mknl");
		DAOUser daonguoi = new DAOUser();
		String loisdt = "";
		String loimatkhau = "";
		String loiemail = "";
		String loidth10so = "";
		String url = "";
		String thongbaothanhcong = "";
		String loitencuphap = "";
		String loiemailcsdl = "";
		String loidiachicuphap = "";
		String urltc = "";
		// bắt lỗi số điện thoại đã có trong database
		if (daonguoi.kiemtrasdt(sdt)) {
			loisdt += "Số Điện Thoại Đã Tồn Tại  " + "Bạn Vui Lòng Nhập Số Điện Thoại Khác Nhé !!!";

			url = "/website/website/register.jsp";
			
		}
		// bắt lỗi email đã có trong database
		if (daonguoi.kiemtraemail(email)) {
			loiemailcsdl += "Email Đã Tồn Tại  " + "Bạn Vui Lòng Nhập Email Khác Nhé !!!";

			url = "/website/register.jsp";
		}
		// bắt lỗi mật khẩu không khớp vs mạt khẩu nhập lại
		if (!password.equals(matkhaunhaplai)) {
			loimatkhau += "Bạn Hãy Nhập Mật Khẩu Nhập Lại Nhé !!!";

			url = "/website/register.jsp";
		}
		// bắt lỗi số điện thoại phải có 10 số

		if (!sdt.matches("\\d{10}")) {
			loidth10so += "Bạn Phải Nhập Số Điện Thoại Có 10 Số Nhé !!!";
			url = "/website/register.jsp";

		}
		// bắt lỗi email sai ký tự
		if (!email.matches("^[A-Za-z0-9+_.-]+@(.+\\.)+com$")) {
			loiemail += "Email Có Cú Pháp Không Đúng  !!!";
			url = "/website/register.jsp";
		}
		if (!ten.matches("^[a-zA-Z ]+$")) {
			loitencuphap += "Tên Có Cú Pháp Không Đúng Bạn Phải Nhập Chữ Nhé !!!";
			url = "/website/register.jsp";
		}
		if (!diachi.matches("^[a-zA-Z ]+$")) {
			loidiachicuphap += "Địa Chỉ Có Cú Pháp Không Đúng Bạn Phải Nhập Chữ Nhé !!!";
			url = "/website/register.jsp";
		} else {
			User nguoisudung = new User(ten, diachi, sdt, email, password, Date.valueOf(ngaysinh));
		    daonguoi.insert(nguoisudung);
				thongbaothanhcong += "Bạn Đã Đăng Ký Thành Công ";
				url = "/website/login.jsp";

			}
		request.setAttribute("ten", ten);
		request.setAttribute("diachi", diachi);
		request.setAttribute("sdt", sdt);
		request.setAttribute("email", email);
		request.setAttribute("matkhau", password);
		request.setAttribute("mknl", matkhaunhaplai);
		request.setAttribute("ngaysinh", ngaysinh);
		request.setAttribute("loisdt", loisdt);
		request.setAttribute("loimatkhau", loimatkhau);
		request.setAttribute("loi10so", loidth10so);
		request.setAttribute("loiemail", loiemail);
		request.setAttribute("loidiachicuphap", loidiachicuphap);
		request.setAttribute("loiemailcsdl", loiemailcsdl);
		request.setAttribute("loitencuphap", loitencuphap);
		request.setAttribute("thongbaothanhcong", thongbaothanhcong);

		request.getRequestDispatcher(url).forward(request, response);

	}


}
