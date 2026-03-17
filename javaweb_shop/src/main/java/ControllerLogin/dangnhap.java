package ControllerLogin;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Dao.DAOUser;
import Entity.User;

/**
 * Servlet implementation class dangnhap
 */
@WebServlet("/website/dangnhap")
public class dangnhap extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public dangnhap() {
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
		String email = request.getParameter("email");
		String matkhau = request.getParameter("mk");
		String url = "";
		String loiemail = "";
		String loidangnhap = "";
		User setkhachhang = new User();
		// set thông tin cho khách hàng
		setkhachhang.setEmail(email);
		setkhachhang.setPassword(matkhau);
		DAOUser khachhangdao = new DAOUser();
		User khachhang = khachhangdao.selectemailandmatkhau(setkhachhang);

		if (khachhang != null) {
			HttpSession session = request.getSession();
			session.setAttribute("khachhang", khachhang);
			// lấy role để phân quyền admin
			int role = khachhang.getRole();
			// Đặt vai trò vào phiên làm việc
			//session.setAttribute("adminrole", role);
            if(role==1)
            {
            	url="/website/role";
            	
            }
            else {
            	url = "/website/index.jsp";
            }
			

		} else {
			loidangnhap = "Tài khoản không tồn tại , bạn hãy đăng ký nhé !!!";

			url = "/website/login.jsp";
		}
        request.setAttribute("email",email);
        request.setAttribute("mk",matkhau);
		request.setAttribute("loidangnhap", loidangnhap);
		request.getRequestDispatcher(url).forward(request, response);

	}

}
