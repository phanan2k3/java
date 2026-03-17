package ControllerAdminUser;

import java.io.IOException;
import java.sql.Date;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Dao.DAOUser;
import Entity.User;

/**
 * Servlet implementation class adduser
 */
@WebServlet("/website/admin/adduser")
public class adduser extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public adduser() {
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
		String password = request.getParameter("password");
		String ngaysinh = request.getParameter("ngaysinh");
		String role = request.getParameter("phanquyen");
		int rl = Integer.parseInt(role);
		DAOUser daonguoi = new DAOUser();
		User nguoi = new User(ten, diachi, sdt, email, password, Date.valueOf(ngaysinh), rl);
		String url = "";
		String thongbaothanhcong = "";
		if (daonguoi.insert(nguoi)) {
			thongbaothanhcong = "Bạn Đã Thêm Người Sử Dụng Thành Công";

			url = "newuser.jsp";
		}
		request.setAttribute("thongbao", thongbaothanhcong);
		request.getRequestDispatcher(url).forward(request, response);
	}

}
