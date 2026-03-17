package ControllerCart;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Dao.DAOUser;
import Dao.DaoCart;
import Entity.Cart;

/**
 * Servlet implementation class xoacart
 */
@WebServlet("/website/xoacart")
public class xoacart extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public xoacart() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
//	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
//		String id = request.getParameter("id");
//		int id_cart=Integer.parseInt(id);
//		DaoCart cart=new DaoCart();
//		if(cart.delete(id_cart))
//		{
//			response.sendRedirect("cart.jsp");
//		}
//	}
//	 
		protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
			

	        // Lấy danh sách cart từ session
		    HttpSession session = request.getSession();

		    String id = request.getParameter("idsp");
			if (id != null) {
				   ArrayList<Cart> danhSachCartSession = (ArrayList<Cart>) session.getAttribute("danhsachcart_session");
				if (danhSachCartSession != null) {
					for (Cart c : danhSachCartSession) {
						if (c.getId_sanpham() == Integer.parseInt(id)) {
							danhSachCartSession.remove(danhSachCartSession.indexOf(c));
							break;
						}
					}
				}
				request.getRequestDispatcher("carttc.jsp").forward(request, response);

			} else {
				request.getRequestDispatcher("carttc.jsp").forward(request, response);
			}

		}
	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
