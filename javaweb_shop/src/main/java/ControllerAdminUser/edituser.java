package ControllerAdminUser;

import java.io.IOException;
import java.sql.Date;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Dao.DAOUser;
import Dao.DaoDanhmuc;
import Entity.Danhmuc;
import Entity.User;

/**
 * Servlet implementation class edituser
 */
@WebServlet("/website/admin/edituser")
public class edituser extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public edituser() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String id = request.getParameter("id");
		int id_user=Integer.parseInt(id);
		DAOUser daonguoi=new DAOUser();
		User nguoi=daonguoi.selectByid(id_user);
		request.setAttribute("list", nguoi);
		request.getRequestDispatcher("newuseredit.jsp").forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String id=request.getParameter("id");
		String ten=request.getParameter("ten");
		String diachi=request.getParameter("diachi");
		String sdt=request.getParameter("sdt");
		String email=request.getParameter("email");
		String matkhau=request.getParameter("matkhau");
		String password=request.getParameter("password");
	    String ngaysinh=request.getParameter("ngaysinh");
	    String pq=request.getParameter("phanquyen");
	    int id_nguoi=Integer.parseInt(id);
	    int role=Integer.parseInt(pq);
	    DAOUser daonguoi=new DAOUser();
	    User nguoi=new User(id_nguoi,ten, diachi, sdt, email, password,Date.valueOf(ngaysinh),role);
	    String tb="";
	    String url="";
	    if(daonguoi.update_useradmin(nguoi))
	    {
	    	tb="Bạn Đã Chập Nhập Thành Công";
	    	
	    	url="newuseredit.jsp";
	    }
	    request.setAttribute("thongbao", tb);
	    request.getRequestDispatcher(url).forward(request, response);
	}

}
