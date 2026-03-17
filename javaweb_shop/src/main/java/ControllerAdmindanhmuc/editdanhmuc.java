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
 * Servlet implementation class editdanhmuc
 */
@WebServlet("/website/admin/editdanhmuc")
public class editdanhmuc extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public editdanhmuc() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String id = request.getParameter("id");
		int id_danhmuc=Integer.parseInt(id);
		DaoDanhmuc daodanhmuc=new DaoDanhmuc();
		Danhmuc danhmuc=daodanhmuc.selectByid(id_danhmuc);
		request.setAttribute("list", danhmuc);
		request.getRequestDispatcher("editdanhmuc.jsp").forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String id=request.getParameter("iddanhmuc");
		String ten=request.getParameter("ten");
		int id_danhmuc=Integer.parseInt(id);
		Danhmuc newdanhmuc=new Danhmuc(id_danhmuc,ten);
		DaoDanhmuc danhmuc=new DaoDanhmuc();
		String url="";
		String thongbao="";
		if(danhmuc.update(newdanhmuc))
		{
			thongbao="Bạn Đã Cập Nhập Danh Mục Thành Công";

			url="editdanhmuc.jsp";
		}
		request.setAttribute("thongbaocapnhap", thongbao);
		request.getRequestDispatcher(url).forward(request, response);
	}

}
