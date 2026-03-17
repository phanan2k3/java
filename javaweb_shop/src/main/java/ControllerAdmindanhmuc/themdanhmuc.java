package ControllerAdmindanhmuc;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Dao.DaoDanhmuc;
import Entity.Danhmuc;

/**
 * Servlet implementation class themdanhmuc
 */
@WebServlet("/website/admin/themdanhmuc")
public class themdanhmuc extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public themdanhmuc() {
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
		try {
			String tendanhmuc = request.getParameter("tendanhmuc");
			String url="";
			String thongbaothanhcong="";
			Danhmuc danhmuc=new Danhmuc(tendanhmuc);
			DaoDanhmuc daodanhmuc=new DaoDanhmuc();
			if(daodanhmuc.insert(danhmuc))
			{

				thongbaothanhcong="Bạn Đã Thêm Danh Mục Thành Công";

				url="addcategory.jsp";
			}
			request.setAttribute("thongbao", thongbaothanhcong);
			request.getRequestDispatcher(url).forward(request, response);
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		

	}

}
