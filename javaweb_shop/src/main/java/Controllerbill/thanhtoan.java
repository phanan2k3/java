package Controllerbill;

import java.io.IOException;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Dao.DaoBill;
import Entity.Bill;
import Entity.Cart;
import Entity.User;

/**
 * Servlet implementation class thanhtoan
 */
@WebServlet("/website/thanhtoan")
public class thanhtoan extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public thanhtoan() {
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
//	protected void doPost(HttpServletRequest request, HttpServletResponse response)
//			throws ServletException, IOException {
//		HttpSession session = request.getSession(true);
//		String id = request.getParameter("iduser");
//		String sl = request.getParameter("sl");
//		String ten = request.getParameter("ten");
//		String diachi = request.getParameter("diachi");
//		String sdt = request.getParameter("sdt");
//		LocalDateTime currentDateTime = LocalDateTime.now();
//		// Chuyển đổi sang múi giờ của Việt Nam
//		ZoneId vietnamZone = ZoneId.of("Asia/Ho_Chi_Minh");
//		ZonedDateTime vietnamDateTime = currentDateTime.atZone(vietnamZone);
//
//		// Định dạng ngày và giờ theo định dạng mong muốn (ví dụ: dd/MM/yyyy HH:mm:ss)
//		DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm:ss");
//		String ngaythanhtoan = vietnamDateTime.format(formatter);
//		String thanhToan = request.getParameter("thanhtoan");
//		String sum = request.getParameter("tong");
//		int tong = Integer.parseInt(sum);
//		int id_user = Integer.parseInt(id);
//		int soluong = Integer.parseInt(sl);
//		String tb = "";
//		String url = "";
//		ArrayList<Cart> cartItems = (ArrayList<Cart>) session.getAttribute("cart");
//		DaoBill daobill = new DaoBill();
//		Bill bill = new Bill(ten, diachi, sdt, thanhToan, ngaythanhtoan, soluong, tong, id_user);
//
//		bill = (Bill) session.getAttribute("bill");
//
//		// Kiểm tra xem có hóa đơn hiện tại trong session không
//
//		if (daobill.insert(bill)) {
//			tb = "Bạn Đã Đặt Hàng Thành Công !!!";
//			session.removeAttribute("khachhang");
//			session.removeAttribute("cart");
//			session.removeAttribute("bill");
//			url = "checkout.jsp";
//
//		}
//
//		request.setAttribute("thongbaotc", tb);
//
//		request.getRequestDispatcher(url).forward(request, response);
//	}
//	protected void doPost(HttpServletRequest request, HttpServletResponse response)
//	        throws ServletException, IOException {
//	    String id = request.getParameter("iduser");
//	    String sl = request.getParameter("sl");
//	    String ten = request.getParameter("ten");
//	    String diachi = request.getParameter("diachi");
//	    String sdt = request.getParameter("sdt");
//	    LocalDateTime currentDateTime = LocalDateTime.now();
//	    ZoneId vietnamZone = ZoneId.of("Asia/Ho_Chi_Minh");
//	    ZonedDateTime vietnamDateTime = currentDateTime.atZone(vietnamZone);
//	    DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm:ss");
//	    String ngaythanhtoan = vietnamDateTime.format(formatter);
//	    String thanhToan = request.getParameter("thanhtoan");
//	    String sum = request.getParameter("tong");
//	    int tong = Integer.parseInt(sum);
//	    int id_user = Integer.parseInt(id);
//	    int soluong = Integer.parseInt(sl);
//	    String tb = "";
//	    String url = "";
//
//	    // Lấy giỏ hàng từ session
//	    HttpSession session = request.getSession(true);
//	    @SuppressWarnings("unchecked")
//	    ArrayList<Cart> cartItems = (ArrayList<Cart>) session.getAttribute("cart");
//
//	    // Kiểm tra xem giỏ hàng có tồn tại không
//	    if (cartItems != null && !cartItems.isEmpty()) {
//	        // Xử lý giỏ hàng, chẳng hạn thêm vào cơ sở dữ liệu và xóa giỏ hàng từ session
//	        DaoBill daobill = new DaoBill();
//	        Bill bill = new Bill(ten, diachi, sdt, thanhToan, ngaythanhtoan, soluong, tong, id_user);
//	        if (daobill.insert(bill)) {
//	            tb = "Bạn Đã Đặt Hàng Thành Công !!!";
//
//	            // Chuyển hướng đến trang checkout.jsp
//	            url = "checkout.jsp";
//	        } else {
//	            // Xử lý khi không thể chèn đơn hàng vào cơ sở dữ liệu
//	            tb = "Không thể xử lý đơn hàng. Vui lòng thử lại sau.";
//	            url = "cart.jsp"; // Hoặc trang nào đó để người dùng quay lại giỏ hàng
//	        }
//	    } else {
//	        // Xử lý trường hợp không có giỏ hàng
//	        tb = "Giỏ hàng của bạn trống. Vui lòng thêm sản phẩm vào giỏ hàng trước khi thanh toán.";
//	        url = "cart.jsp"; // Hoặc trang nào đó để người dùng quay lại giỏ hàng
//	    }
//
//	    // Thông báo đặt hàng thành công hoặc thông báo trống giỏ hàng
//	    request.setAttribute("thongbaotc", tb);
//	    request.getRequestDispatcher(url).forward(request, response);
//	}
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		HttpSession session = request.getSession();
		User nguoi = (User) session.getAttribute("khachhang");
		String tb = "";
		String url = "";
		if (nguoi != null) {

			String id = request.getParameter("iduser");
			String idp = request.getParameter("idsp");
			int id_sp = Integer.parseInt(idp);
			int id_user = Integer.parseInt(id);
			String sl = request.getParameter("sl");
			String ten = request.getParameter("ten");
			String diachi = request.getParameter("diachi");
			String sdt = request.getParameter("sdt");
			LocalDateTime currentDateTime = LocalDateTime.now();
			// Chuyển đổi sang múi giờ của Việt Nam
			ZoneId vietnamZone = ZoneId.of("Asia/Ho_Chi_Minh");
			ZonedDateTime vietnamDateTime = currentDateTime.atZone(vietnamZone);

			// Định dạng ngày và giờ theo định dạng mong muốn (ví dụ: dd/MM/yyyy HH:mm:ss)
			DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm:ss");
			String ngaythanhtoan = vietnamDateTime.format(formatter);
			String thanhToan = request.getParameter("thanhtoan");
			String sum = request.getParameter("tong");
			int tong = Integer.parseInt(sum);
          
			int soluong = Integer.parseInt(sl);
			  String trangthai=request.getParameter("trangthai");
			Bill newbill = new Bill();

//			newbill.setTen(ten);
//			newbill.setDiachi(diachi);
//			newbill.setSdt(sdt);
//			newbill.setPttt(thanhToan);
//			
//			newbill.setNagydathang(ngaythanhtoan);
//			newbill.setSoluong(soluong);
//			newbill.setTongbill(tong);
//			newbill.setId_user(nguoi.getId_user());
			DaoBill daobill = new DaoBill();

			Bill bill = new Bill(ten, diachi, sdt, thanhToan, ngaythanhtoan, soluong, tong, id_user,trangthai);
			if (daobill.insert(bill)) {
				tb = "Bạn Đã Đặt Hàng Thành Công !!!";
				// Chuyển hướng đến trang checkout.jsp


				url = "thanhcong.jsp";
			}
			ArrayList<Cart> danhSachCartSession = (ArrayList<Cart>) session.getAttribute("danhsachcart_session");
			if (danhSachCartSession != null) {
				danhSachCartSession.clear(); // Loại bỏ tất cả các phần tử từ danh sách
			}

		}
		request.setAttribute("thongbaotc", tb);
		request.getRequestDispatcher(url).forward(request, response);
	}
}
