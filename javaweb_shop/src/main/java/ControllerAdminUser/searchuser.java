package ControllerAdminUser;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import ControllerAdminProduct.updatesp;
import Dao.DAOUser;
import Dao.DaoSanpham;
import Entity.User;
import Entity.sanpham;

/**
 * Servlet implementation class searchuser
 */
@WebServlet("/website/admin/searchuser")
public class searchuser extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public searchuser() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String key = request.getParameter("keyword");

		DAOUser daonguoi = new DAOUser();
		ArrayList<User> sp = daonguoi.timkiem(key);
		request.setAttribute("list", sp);
		request.getRequestDispatcher("userfind.jsp").forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
