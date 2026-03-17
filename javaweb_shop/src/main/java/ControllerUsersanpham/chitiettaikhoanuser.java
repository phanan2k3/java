package ControllerUsersanpham;

import java.io.IOException;
import java.sql.Date;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Dao.DAOUser;
import Entity.User;

/**
 * Servlet implementation class chitiettaikhoanuser
 */
@WebServlet("/website/chitiettaikhoanuser")
public class chitiettaikhoanuser extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public chitiettaikhoanuser() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
//		doGet(request, response);
		String id=request.getParameter("id");
		String ten=request.getParameter("ten");
		String diachi=request.getParameter("diachi");
		String sdt=request.getParameter("sdt");
		String email=request.getParameter("email");
		String matkhau=request.getParameter("matkhau");
		String password=request.getParameter("password");
	    String ngaysinh=request.getParameter("ngaysinh");
	    int id_nguoi=Integer.parseInt(id);
	    DAOUser daonguoi=new DAOUser();
	    User nguoi=new User(id_nguoi,ten, diachi, sdt, email, password,Date.valueOf(ngaysinh));
	    String tb="";
	    String url="";
	    HttpSession session=request.getSession();
	    if(daonguoi.update(nguoi))
	    {
	    	tb="Bạn Đã Cập Nhập Thành Công Bạn Hãy Đăng Nhập Lại Nhé Yêu Yêu";
	    	 session.removeAttribute("khachhang");
	    	url="taikhoan.jsp";
	    }
	    request.setAttribute("thongbao", tb);
	    request.getRequestDispatcher(url).forward(request, response);
	}

}
