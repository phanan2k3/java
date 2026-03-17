package ControllerAdminProduct;

import java.io.File;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import Dao.DaoDanhmuc;
import Dao.DaoSanpham;
import Entity.Danhmuc;
import Entity.sanpham;

/**
 * Servlet implementation class updatesp
 */
@MultipartConfig
@WebServlet("/website/admin/updatesp")
public class updatesp extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public updatesp() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String id = request.getParameter("id");
		int id_sp = Integer.parseInt(id);
		DaoSanpham daosp = new DaoSanpham();
		sanpham sp = daosp.selectByid(id_sp);
		request.setAttribute("list", sp);
		request.getRequestDispatcher("editproduct.jsp").forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String id = request.getParameter("id");
		String ten = request.getParameter("ten");
		String mota = request.getParameter("mota");
		String tendanhmuc = request.getParameter("tendanhmuc");
		String gia = request.getParameter("gia");
		int price = Integer.parseInt(gia);
		int id_sp = Integer.parseInt(id);
		int id_danhmuc = Integer.parseInt(tendanhmuc);
		Part part = request.getPart("anh"); // Lấy phần tệp ảnh từ biểu mẫu
		String filename = part.getSubmittedFileName();
		DaoDanhmuc daodanhmuc=new DaoDanhmuc();
		Danhmuc danhmuc=daodanhmuc.selectByid(id_danhmuc);
		DaoSanpham daoSanpham = new DaoSanpham();
		
		sanpham sp = new sanpham(id_sp, ten, price, filename, mota,id_danhmuc);

		String path = getServletContext().getRealPath("imgupload");
		File uploadDir = new File(path);
		if (!uploadDir.exists()) {
			uploadDir.mkdirs();
		}
		System.out.println(path);

		File f = new File(path);
		part.write(path + File.separator + filename);

		String url = "";
		String thongbaothanhcong = "";

		if (daoSanpham.update(sp)) {
			thongbaothanhcong = "Bạn Đã Cập Nhập Sản Phẩm Thành Công";
			url = "editproduct.jsp";
		}
     
		request.setAttribute("thongbao", thongbaothanhcong);
		request.getRequestDispatcher(url).forward(request, response);
	}

//	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
//	    String id = request.getParameter("id");
//	    String ten = request.getParameter("ten");
//	    String mota = request.getParameter("mota");
//	    String tendanhmuc = request.getParameter("tendanhmuc");
//	    String gia = request.getParameter("gia");
//	    String url = "";
//
//	    if (ten != null && !ten.isEmpty() && mota != null && !mota.isEmpty() &&
//	        tendanhmuc != null && !tendanhmuc.isEmpty() && gia != null && !gia.isEmpty()) {
//	        try {
//	            int price = Integer.parseInt(gia);
//	            int id_sp = Integer.parseInt(id);
//	            int id_danhmuc = Integer.parseInt(tendanhmuc);
//
//	            Part part = request.getPart("anh");
//	            String filename = part.getSubmittedFileName();
//
//	            DaoSanpham daoSanpham = new DaoSanpham();
//	            sanpham sp = new sanpham(id_sp, ten, price, filename, mota, id_danhmuc);
//
//	            String path = getServletContext().getRealPath("imgupload");
//	            File uploadDir = new File(path);
//
//	            if (!uploadDir.exists()) {
//	                uploadDir.mkdirs();
//	            }
//
//	            File f = new File(path);
//	            part.write(path + File.separator + filename);
//
//	            if (daoSanpham.update(sp)) {
//	                url = "editproduct.jsp";
//	                request.setAttribute("thongbao", "Bạn Đã Cập Nhập Sản Phẩm Thành Công");
//	            } else {
//	                url = "editproduct.jsp";
//	                request.setAttribute("thongbao", "Lỗi khi cập nhật sản phẩm");
//	            }
//	        } catch (NumberFormatException e) {
//	            url = "editproduct.jsp";
//	            request.setAttribute("thongbao", "Lỗi: Giá không hợp lệ");
//	        } catch (Exception e) {
//	            url = "editproduct.jsp";
//	            request.setAttribute("thongbao", "Lỗi trong quá trình xử lý");
//	        }
//	    } else {
//	        url = "editproduct.jsp";
//	        request.setAttribute("thongbao", "Dữ liệu không hợp lệ");
//	    }
//
//	    request.getRequestDispatcher(url).forward(request, response);
//	}

}
