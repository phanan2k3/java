package ControllerCart;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.Iterator;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.jasper.tagplugins.jstl.core.Out;

import Dao.DaoCart;
import Entity.Cart;

/**
 * Servlet implementation class addcart
 */
@WebServlet("/website/addcart")
public class addcart extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public addcart() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
//	protected void doGet(HttpServletRequest request, HttpServletResponse response)
//	        throws ServletException, IOException {
//	    int id_user = Integer.parseInt(request.getParameter("id"));
//	    int id_sp = Integer.parseInt(request.getParameter("idsp"));
//	    String anh = request.getParameter("anh");
//	    String ten = request.getParameter("ten");
//	    int gia = Integer.parseInt(request.getParameter("gia"));
//
//	    // Validate input parameters
//	    if (anh == null || ten == null) {
//	        // Handle the error, maybe return an error message or redirect to an error page
//	        return;
//	    }
//
//	    // Create a new item for the cart
//	    Cart newItem = new Cart(id_user, id_sp, anh, ten, 1, gia, 1 * gia);
//
//	    // Retrieve existing cart from the session
//	    HttpSession session = request.getSession(true);
//	    @SuppressWarnings("unchecked")
//	    ArrayList<Cart> cartItems = (ArrayList<Cart>) session.getAttribute("cart");
//
//	    // If the cart doesn't exist, create a new one
//	    if (cartItems == null) {
//	        cartItems = new ArrayList<>();
//	    }
//
//	    // Check if the item is already in the cart
//	    boolean itemExists = false;
//	    for (Cart cartItem : cartItems) {
//	        if (cartItem.getId_sanpham() == newItem.getId_sanpham()) {
//	            cartItem.setSoluong(cartItem.getSoluong() + 1);
//	            cartItem.setTong(cartItem.getSoluong() * cartItem.getGia());
//	            itemExists = true;
//	            break;
//	        }
//	    }
//
//	    // If the item is not in the cart, add it
//	    if (!itemExists) {
//	        cartItems.add(newItem);
//
//	        // Insert the new item into the database
//	        DaoCart daogiohang = new DaoCart();
//	        if (!daogiohang.insert(newItem)) {
//	        	
//	        }
//	    }
//
//	    // Update the session with the modified cart
//	    session.setAttribute("cart", cartItems);
//
//	    // Set attributes for the response
//	    String tb = "Sản Phẩm Đã Được Thêm Vào Giỏ Hàng !!!";
//	    String tbsai = "";
//	    String url = "/website/cart.jsp";
//
//	    request.setAttribute("thongbaocart", tb);
//	    request.setAttribute("thongbaocartsai", tbsai);
//	    request.getRequestDispatcher(url).forward(request, response);
//	}
//	protected void doGet(HttpServletRequest request, HttpServletResponse response)
//			throws ServletException, IOException {
//		int id_user = Integer.parseInt(request.getParameter("id"));
//		int id_sp = Integer.parseInt(request.getParameter("idsp"));
//		String anh = request.getParameter("anh");
//		String ten = request.getParameter("ten");
//		int soluong = 1;
//		int theodoisoluong = 0;
//		int gia = Integer.parseInt(request.getParameter("gia"));
//		int tongtien = soluong * gia;
//		String tb = "";
//		String tbsai = "";
//		String url = "";
//		DaoCart daogiohang = new DaoCart();
//		Cart setgiohang = new Cart();
//		setgiohang.setId_user(id_user);
//		setgiohang.setId_sanpham(id_sp);
//		setgiohang.setImg(anh);
//		setgiohang.setTen(ten);
//		setgiohang.setSoluong(soluong);
//		setgiohang.setGia(gia);
//		setgiohang.setTong(tongtien);
//		Cart giohang = new Cart(id_user, id_sp, anh, ten, soluong, gia, tongtien);
//		if (daogiohang.insert(giohang)) {
//		
//			tb = "Sản Phẩm Đã Được Thêm Vào Giỏ Hàng !!!";
//
//			url = "/website/cart.jsp";
//
//		}
//
//		request.setAttribute("thongbaocart", tb);
//		request.setAttribute("thongbaocartsai", tbsai);
//		request.getRequestDispatcher(url).forward(request, response);
//	}
//	protected void doGet(HttpServletRequest request, HttpServletResponse response)
//	        throws ServletException, IOException {
//	    int id_user = Integer.parseInt(request.getParameter("id"));
//	    int id_sp = Integer.parseInt(request.getParameter("idsp"));
//	    String anh = request.getParameter("anh");
//	    String ten = request.getParameter("ten");
//	    int soluong = 1;
//	    int gia = Integer.parseInt(request.getParameter("gia"));
//	    int tongtien = soluong * gia;
//	    String tb = "";
//	    String tbsai = "";
//	    String url = "/website/cart.jsp"; // Nếu không có lỗi, mặc định chuyển đến trang giỏ hàng
//    	DaoCart daogiohang = new DaoCart();
//	    try {
//	        // Lấy giỏ hàng hiện tại từ session
//	        HttpSession session = request.getSession();
//	        Cart giohang = (Cart) session.getAttribute("giohang");
//
//	        // Nếu giỏ hàng không tồn tại, tạo mới
//	        if (giohang == null) {
//	            giohang = new Cart();
//	        }
//
//	        // Thêm sản phẩm vào giỏ hàng
//	        giohang.setId_user(id_user);
//	        giohang.setId_sanpham(id_sp);
//	        giohang.setImg(anh);
//	        giohang.setTen(ten);
//	        giohang.setSoluong(soluong);
//	        giohang.setGia(gia);
//	        giohang.setTong(tongtien);
//
//	        // Lưu giỏ hàng vào session
//	        session.setAttribute("giohang", giohang);
//	        daogiohang.insert(giohang);
//	        tb = "Sản Phẩm Đã Được Thêm Vào Giỏ Hàng !!!";
//	    } catch (Exception e) {
//	        // Xử lý lỗi nếu có
//	        e.printStackTrace();
//	      
//	    }
//
//	    request.setAttribute("thongbaocart", tb);
//	    request.setAttribute("thongbaocartsai", tbsai);
//	    request.getRequestDispatcher(url).forward(request, response);
//	}
//	protected void doGet(HttpServletRequest request, HttpServletResponse response)
//	        throws ServletException, IOException {
//	    int id_user = Integer.parseInt(request.getParameter("id"));
//	    int id_sp = Integer.parseInt(request.getParameter("idsp"));
//	    String anh = request.getParameter("anh");
//	    String ten = request.getParameter("ten");
//	    int soluong = 1;
//	    int gia = Integer.parseInt(request.getParameter("gia"));
//	    int tongtien = soluong * gia;
//	    String tb = "";
//	    String tbsai = "";
//	    String url = "/website/cart.jsp"; // Nếu không có lỗi, mặc định chuyển đến trang giỏ hàng
//    	DaoCart daogiohang = new DaoCart();
//	    try {
//	        // Lấy giỏ hàng hiện tại từ session
//	        HttpSession session = request.getSession();
//	        Cart giohang = (Cart) session.getAttribute("giohang");
//
//	        // Nếu giỏ hàng không tồn tại, tạo mới
//	        if (giohang == null) {
//	            giohang = new Cart();
//	        }
//
//	        // Thêm sản phẩm vào giỏ hàng
//	        giohang.setId_user(id_user);
//	        giohang.setId_sanpham(id_sp);
//	        giohang.setImg(anh);
//	        giohang.setTen(ten);
//	        giohang.setSoluong(soluong);
//	        giohang.setGia(gia);
//	        giohang.setTong(tongtien);
//
//	        // Lưu giỏ hàng vào session
//	        session.setAttribute("giohang", giohang);
//	        daogiohang.insert(giohang);
//	        tb = "Sản Phẩm Đã Được Thêm Vào Giỏ Hàng !!!";
//	    } catch (Exception e) {
//	        // Xử lý lỗi nếu có
//	        e.printStackTrace();
//	      
//	    }
//
//	    request.setAttribute("thongbaocart", tb);
//	    request.setAttribute("thongbaocartsai", tbsai);
//	    request.getRequestDispatcher(url).forward(request, response);
//	}
//	protected void doGet(HttpServletRequest request, HttpServletResponse response)
//            throws ServletException, IOException {
//        try {
//            // Lấy thông tin sản phẩm từ request
//            int id_user = Integer.parseInt(request.getParameter("id"));
//            int id_sp = Integer.parseInt(request.getParameter("idsp"));
//            String anh = request.getParameter("anh");
//            String ten = request.getParameter("ten");
//            int soluong = 1;
//            int gia = Integer.parseInt(request.getParameter("gia"));
//            int tongtien = soluong * gia;
//
//            // Tạo đối tượng CartItem để đại diện cho sản phẩm
//            Cart newItem = new Cart(id_user, id_sp, anh, ten, soluong, gia, tongtien);
//
//            // Lấy giỏ hàng hiện tại từ phiên session
//            HttpSession session = request.getSession();
//            ArrayList<Cart> cart = (ArrayList<Cart>) session.getAttribute("cart");
//
//            // Nếu giỏ hàng không tồn tại, tạo mới
//            if (cart == null) {
//                cart = new ArrayList<>();
//            }
//
//            // Kiểm tra xem sản phẩm đã tồn tại trong giỏ hàng chưa
//            boolean itemExists = false;
//            for (Cart item : cart) {
//                if (item.getId_sanpham() == newItem.getId_sanpham()) {
//                    // Nếu sản phẩm đã tồn tại, cập nhật số lượng và tổng tiền
//                    item.setSoluong(item.getSoluong() + newItem.getSoluong());
////                    item.setTongtien(item.getGia() * item.getSoluong());
//                    item.setTong(item.getGia() * item.getSoluong());
//                    itemExists = true;
//                    break;
//                }
//            }
//
//            // Nếu sản phẩm chưa tồn tại, thêm mới vào giỏ hàng
//            if (!itemExists) {
//                cart.add(newItem);
//                request.setAttribute("thongbaocart", "Sản phẩm đã được thêm vào giỏ hàng!");
//            }
//
//            // Lưu giỏ hàng vào phiên session
//            session.setAttribute("cart", cart);
//
//            // Lưu giỏ hàng vào cơ sở dữ liệu
//            DaoCart daoCart = new DaoCart();
//            daoCart.insert(newItem);
//
//            // Chuyển hướng về trang giỏ hàng hoặc trang sản phẩm
//            response.sendRedirect(request.getContextPath() + "cart.jsp");
//        } catch (Exception e) {
//            // Xử lý lỗi nếu có
//            e.printStackTrace();
//            response.getWriter().println("Có lỗi xảy ra khi thêm sản phẩm vào giỏ hàng.");
//        }
//    }

//	protected void doGet(HttpServletRequest request, HttpServletResponse response)
//			throws ServletException, IOException {
//		int id_user = Integer.parseInt(request.getParameter("id"));
//		int id_sp = Integer.parseInt(request.getParameter("idsp"));
//		String anh = request.getParameter("anh");
//		String ten = request.getParameter("ten");
//		int soluong = 1;
//		int gia = Integer.parseInt(request.getParameter("gia"));
//		int tongtien = soluong * gia;
//		String tb = "";
//		String tbsai = "";
//		String url = ""; // Nếu không có lỗi, mặc định chuyển đến trang giỏ hàng
//		DaoCart daogiohang = new DaoCart();
//		// tạo danh sách cart
//		ArrayList<Cart> danhsachcart = new ArrayList<Cart>();
//		Cart cart = new Cart();
//		cart.setId_user(id_user);
//		cart.setId_sanpham(id_sp);
//		cart.setImg(anh);
//		cart.setTen(ten);
//		cart.setSoluong(soluong);
//		cart.setGia(gia);
//		cart.setTong(tongtien);
//		HttpSession session = request.getSession();
//		ArrayList<Cart> cart_list = (ArrayList<Cart>) session.getAttribute("cart_list");
//		if(cart_list==null)
//		{
//			danhsachcart.add(cart);
//			session.setAttribute("cart_list", danhsachcart);
//			System.out.println("ok");
//			
//		}
//		request.setAttribute("thongbaocart", tb);
//		request.setAttribute("thongbaocartsai", tbsai);
//		request.getRequestDispatcher(url).forward(request, response);
//	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */

//	protected void doGet(HttpServletRequest request, HttpServletResponse response)
//			throws ServletException, IOException {
//		HttpSession session = request.getSession();
//		int id_user = Integer.parseInt(request.getParameter("id"));
//		int id_sp = Integer.parseInt(request.getParameter("idsp"));
//		String anh = request.getParameter("anh");
//		String ten = request.getParameter("ten");
//		int gia = Integer.parseInt(request.getParameter("gia"));
//		int soluong = 1;
//		int tongtien = soluong * gia;
//		ArrayList<Cart> cartlist = (ArrayList<Cart>) session.getAttribute("sanpham");
//		if (cartlist == null) {
//			cartlist = new ArrayList<>();
//		}
//		Cart cart = new Cart();
//		cart.setId_user(id_user);
//		cart.setId_sanpham(id_sp);
//		cart.setImg(anh);
//		cart.setTen(ten);
//		cart.setSoluong(soluong);
//		cart.setGia(gia);
//		cart.setTong(tongtien);
//		cartlist.add(cart);
//		session.setAttribute("list", cartlist);
//		
//
//	}
//	protected void doGet(HttpServletRequest request, HttpServletResponse response)
//			throws ServletException, IOException {
//		int id_user = Integer.parseInt(request.getParameter("id"));
//		int id_sp = Integer.parseInt(request.getParameter("idsp"));
//		String anh = request.getParameter("anh");
//		String ten = request.getParameter("ten");
//		int gia = Integer.parseInt(request.getParameter("gia"));
//		int soluong = 1;
//	
//
//        HttpSession session = request.getSession();
//        ArrayList<Object[]> cart = (ArrayList<Object[]>) session.getAttribute("cart");
//
//        if (cart == null) {
//            cart = new ArrayList<>();
//            session.setAttribute("cart", cart);
//        }
//
//        int i = 0;
//        int theodoisl = 0;
//        double tongtien = soluong * gia;
//
//        if (cart.size() > 0) {
//            for (Object[] item : cart) {
//                if (item[0].equals(id_sp)) {
//                    soluong += (int) item[4];
//                    theodoisl = 1;
//                    item[4] = soluong;
//                    break;
//                }
//                i++;
//            }
//        }
//
//
//        if (theodoisl == 0) {
//            Object[] newItem = {id_sp, anh, ten, soluong, gia, tongtien };
//            cart.add(newItem);
//        }
//
//        // Your code to redirect or respond to the client
//        // Example redirect:
//        response.sendRedirect("cart.jsp");
//    }
//	

//	protected void doGet(HttpServletRequest request, HttpServletResponse response)
//			throws ServletException, IOException {
//		try (PrintWriter out = response.getWriter()) {
//			ArrayList<Cart> danhsachcart = new ArrayList<>();
//			int id_user = Integer.parseInt(request.getParameter("id"));
//			int id_sp = Integer.parseInt(request.getParameter("idsp"));
//			String anh = request.getParameter("anh");
//			String ten = request.getParameter("ten");
//			int gia = Integer.parseInt(request.getParameter("gia"));
//			int soluong = 1;
//			int tongtien = soluong * gia;
//			Cart cart = new Cart();
//			cart.setId_user(id_user);
//			cart.setId_sanpham(id_sp);
//			cart.setImg(anh);
//			cart.setTen(ten);
//			cart.setSoluong(soluong);
//			cart.setGia(gia);
//			cart.setTong(tongtien);
//			HttpSession session = request.getSession();
//			ArrayList<Cart> danhsachcartsession = (ArrayList<Cart>) session.getAttribute("danhsachcart_session");
//			if (danhsachcartsession == null) {
//				danhsachcart.add(cart);
//				session.setAttribute("danhsachcart_session", danhsachcart);
//				out.println("ok nha cu ");
//			} else {
//		
//				danhsachcart = danhsachcartsession;
//
//				boolean exist = false;
//				for (Cart kq : danhsachcartsession) {
//					if(cart.getId_sanpham()==id_sp)
//					{
//						exist = true;
//						out.println("tontai");
//								
//					}
//					
//				}
//				if (!exist) {
//					danhsachcart.add(cart);
//					out.println("added");
//				}
//			}
//		}
//	}
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {

	        // Khởi tạo danh sách cart
	        ArrayList<Cart> danhSachCart = new ArrayList<>();

	        // Lấy thông tin từ request
	        int idUser = Integer.parseInt(request.getParameter("id"));
	        int idSanPham = Integer.parseInt(request.getParameter("idsp"));
	        String anh = request.getParameter("anh");
	        String ten = request.getParameter("ten");
	        int gia = Integer.parseInt(request.getParameter("gia"));
	        int soLuong = 1;
	        int tongTien = soLuong * gia;
            String url="";
            String tb="";
            String tbsai="";
	        // Tạo đối tượng Cart
	        Cart cart = new Cart();
	        cart.setId_user(idUser);
	        cart.setId_sanpham(idSanPham);
	        cart.setImg(anh);
	        cart.setTen(ten);
	        cart.setSoluong(soLuong);
	        cart.setGia(gia);
	        cart.setTong(tongTien);
           
	        // Lấy session từ request
	        HttpSession session = request.getSession();

	        // Lấy danh sách cart từ session
	        ArrayList<Cart> danhSachCartSession = (ArrayList<Cart>) session.getAttribute("danhsachcart_session");

	        // Nếu danh sách cart session chưa tồn tại, thêm cart vào danh sách mới
	        if (danhSachCartSession == null) {
	            danhSachCart.add(cart);
	            session.setAttribute("danhsachcart_session", danhSachCart);
	            tb= "Sản phẩm đã được thêm vào giỏ hàng !";
	            url="carttc.jsp";
	        } else {
	            danhSachCart = danhSachCartSession;

	            // Kiểm tra xem sản phẩm đã tồn tại trong danh sách chưa
	            boolean tonTai = false;
	            for (Cart kq : danhSachCartSession) {
	            	 System.out.println("c.getId(): " + kq.getId_sanpham());
	                 System.out.println("id: " + idSanPham);
	                if (kq.getId_sanpham() == idSanPham ) {
	                    tonTai = true;
	                    tbsai= "Sản phẩm đã tồn tại trong giỏ hàng!";
			            url="index.jsp";
	                   // out.println("tontai");
	                }
	            }

	            // Nếu sản phẩm chưa tồn tại, thêm vào danh sách
	            if (!tonTai) {
	                danhSachCart.add(cart);
	               // out.println("added");
	                tb= "Sản phẩm đã được thêm vào giỏ hàng ở việt lammm!";
		            url="carttc.jsp";
	            }
	        }
	    
		request.setAttribute("thongbaocart", tb);
		request.setAttribute("thongbaocartsai", tbsai);
		request.getRequestDispatcher(url).forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
