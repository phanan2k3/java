package ControllerCart;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Entity.Cart;

/**
 * Servlet implementation class soluongcart
 */
@WebServlet("/website/soluongcart")
public class soluongcart extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public soluongcart() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
//	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
//	
//		String action = request.getParameter("action");
//		int id = Integer.parseInt(request.getParameter("idsp"));
//	    HttpSession session = request.getSession();
//
//        // Lấy danh sách cart từ session
//        ArrayList<Cart> danhSachCartSession = (ArrayList<Cart>) session.getAttribute("danhsachcart_session");
//	
//
//		if (action != null && id >= 1) {
//			if (action.equals("tang")) {
//				for (Cart c :danhSachCartSession) {
//					if (c.getId_sanpham() == id) {
//						int quantity = c.getSoluong();
//						quantity++;
//						c.setSoluong(quantity);
//						
//						request.getRequestDispatcher("carttc.jsp").forward(request, response);
//					}
//				}
//			}
//
//			if (action.equals("giam")) {
//				for (Cart c :danhSachCartSession) {
//					if (c.getId_sanpham() == id && c.getSoluong()>1)  {
//						int quantity = c.getSoluong();
//						quantity--;
//						c.setSoluong(quantity);
//						break;
//					}
//				}
//				request.getRequestDispatcher("carttc.jsp").forward(request, response);
//			}
//
//		} else {
//			request.getRequestDispatcher("carttc.jsp").forward(request, response);
//		}
//		}
//	
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        int id = Integer.parseInt(request.getParameter("idsp"));
        HttpSession session = request.getSession();

        // Lấy danh sách cart từ session
        ArrayList<Cart> danhSachCartSession = (ArrayList<Cart>) session.getAttribute("danhsachcart_session");

        // Kiểm tra và khởi tạo danhSachCartSession nếu nó là null
        if (danhSachCartSession == null) {
            danhSachCartSession = new ArrayList<>();
        }

        if (action != null && id >= 1) {
            if (action.equals("tang")) {
                for (Cart c : danhSachCartSession) {
                    if (c.getId_sanpham() == id) {
                        int quantity = c.getSoluong();
                        quantity++;
                        c.setSoluong(quantity);
                        break; // Thêm break để dừng vòng lặp sau khi tăng số lượng
                    }
                }
            } else if (action.equals("giam")) {
                for (Cart c : danhSachCartSession) {
                    if (c.getId_sanpham() == id && c.getSoluong() > 1) {
                        int quantity = c.getSoluong();
                        quantity--;
                        c.setSoluong(quantity);
                        break; // Thêm break để dừng vòng lặp sau khi giảm số lượng
                    }
                }
            }

            // Cập nhật danh sách cart vào session
            session.setAttribute("danhsachcart_session", danhSachCartSession);
        }

        // Chuyển hướng về trang carttc.jsp
        request.getRequestDispatcher("carttc.jsp").forward(request, response);
    }


	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doGet(request, response);
	}

}
