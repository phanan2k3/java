package ControllerAdminbill;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Dao.DaoBill;
import Dao.DaoDanhmuc;
import Entity.Bill;
import Entity.Danhmuc;

/**
 * Servlet implementation class editbill
 */
@WebServlet("/website/admin/editbill")
public class editbill extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public editbill() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String id = request.getParameter("id");
		int id_bill=Integer.parseInt(id);
		DaoBill daobill = new DaoBill();
		Bill bill=daobill.selectByid(id_bill);
		request.setAttribute("list", bill);
		request.getRequestDispatcher("editbill.jsp").forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String id=request.getParameter("iddanhmuc");
		String ten=request.getParameter("ten");
		int id_danhmuc=Integer.parseInt(id);
		Bill bill=new Bill(id_danhmuc,ten);
		DaoBill daobill = new DaoBill();
		String url="";
		String thongbao="";
		if(daobill.update(bill))
		{
			thongbao="Bạn Đã Cập Nhập Trạng Thái Đơn Hàng Thành Công";

			url="editbill.jsp";
		}
		request.setAttribute("thongbaocapnhap", thongbao);
		request.getRequestDispatcher(url).forward(request, response);
	}

}
