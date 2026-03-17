package ControllerAdminProduct;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import Dao.DaoSanpham;
import Entity.sanpham;

/**
 * Servlet implementation class themsanpham
 */
@MultipartConfig
@WebServlet("/website/admin/themsanpham")
public class themsanpham extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public themsanpham() {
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
		String ten = request.getParameter("ten");
		String mota = request.getParameter("mota");
		String gia = request.getParameter("gia");
		String tendanhmuc = request.getParameter("tendanhmuc");
		int price = Integer.parseInt(gia);
		int id_danhmuc = Integer.parseInt(tendanhmuc);
		Part part = request.getPart("anh"); // Lấy phần tệp ảnh từ biểu mẫu
		String filename = part.getSubmittedFileName();
		DaoSanpham daoSanpham = new DaoSanpham();
		sanpham sp = new sanpham(ten, price, filename, mota, id_danhmuc);


		  String path = getServletContext().getRealPath("imgupload") ;
		  File uploadDir = new File(path);
		  if (!uploadDir.exists()) {
		      uploadDir.mkdirs();
		  }
		  System.out.println(path);
		
		File f = new File(path);
		part.write(path + File.separator + filename);

		String url = "";
		String thongbaothanhcong = "";

		if (daoSanpham.insert(sp)) {
			thongbaothanhcong = "Bạn Đã Thêm Sản Phẩm Thành Công";
			url = "addproduct.jsp";
		}

		request.setAttribute("thongbao", thongbaothanhcong);
		request.getRequestDispatcher(url).forward(request, response);
	}

}
//String realpath = request.getServletContext().getRealPath("/uploads");
//String filename = Paths.get(part.getSubmittedFileName()).getFileName().toString();
//if(!Files.exists(Paths.get(realpath)))
//{
//	Files.createDirectory(Paths.get(realpath));
//}
//part.write(realpath+ "/" + filename);