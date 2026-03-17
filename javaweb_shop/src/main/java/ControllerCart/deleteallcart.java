package ControllerCart;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Dao.DaoCart;
import Entity.Cart;

/**
 * Servlet implementation class deleteallcart
 */
@WebServlet("/website/deleteallcart")
public class deleteallcart extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public deleteallcart() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
//	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
//		      DaoCart giohang=new DaoCart();
//		      String tb="";
//		      if(giohang.deleleAll())
//		      {
//		    	 
//		    	 request.getRequestDispatcher("cart.jsp").forward(request, response);
//		      }
//		    		  
//	}
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Lấy danh sách cart từ session
        HttpSession session = request.getSession();
        

        String id = request.getParameter("idsp");
        if (id != null) {
            ArrayList<Cart> danhSachCartSession = (ArrayList<Cart>) session.getAttribute("danhsachcart_session");
            if (danhSachCartSession != null) {
                // Xóa sản phẩm theo ID
                Iterator<Cart> iterator = danhSachCartSession.iterator();
                while (iterator.hasNext()) {
                    Cart c = iterator.next();
                    if (c.getId_sanpham() == Integer.parseInt(id)) {
                        iterator.remove();
                        break;
                    }
                }
            }
        } else {
            // Xóa tất cả sản phẩm từ danh sách cart
            session.removeAttribute("danhsachcart_session");
        }

        request.getRequestDispatcher("carttc.jsp").forward(request, response);
    }

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
