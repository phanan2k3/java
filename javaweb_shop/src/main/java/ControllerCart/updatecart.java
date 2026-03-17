package ControllerCart;

import java.io.IOException;
import java.util.Enumeration;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Dao.DaoCart;
import Entity.Cart;

/**
 * Servlet implementation class updatecart
 */
@WebServlet("/website/updatecart")
public class updatecart extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public updatecart() {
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
		Enumeration<String> parameterNames = request.getParameterNames();
		DaoCart cart = new DaoCart();
		String url = "";
		while (parameterNames.hasMoreElements()) {
			String paramName = parameterNames.nextElement();

			// Lọc ra các tham số có tên bắt đầu bằng "quantity_"
			if (paramName.startsWith("soluong_")) {
				String productId = paramName.replace("soluong_", "");
				String quantity = request.getParameter(paramName);
				int id_cart = Integer.parseInt(productId);
				int sl = Integer.parseInt(quantity);

				// Bây giờ bạn có thể sử dụng productId và quantity để cập nhật dữ liệu
				// Ví dụ: Lưu vào cơ sở dữ liệu hoặc thực hiện các xử lý khác
				if (cart.updateQuantity(sl, id_cart)) {
					url = "/website/cart.jsp";
				}
			}
		}
		request.getRequestDispatcher(url).forward(request, response);
	}

}
