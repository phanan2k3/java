package ControllerUsersanpham;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Dao.DaoSanpham;
import Entity.sanpham;

/**
 * Servlet implementation class timkiemsp
 */
@WebServlet("/website/timkiemsp")
public class timkiemsp extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public timkiemsp() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String key = request.getParameter("tukhoa");

		DaoSanpham daosp = new DaoSanpham();
		ArrayList<sanpham> sp = daosp.timkiem(key);
		String url = "";
		String tb = "";
		if (sp != null) {
			request.setAttribute("list", sp);
			url = "timkiemsp.jsp";
		} else {
			tb = "Sản Phẩm Không có";

			url = "timkiemsp.jsp";

		}
		request.setAttribute("thongbao", tb);
		request.getRequestDispatcher(url).forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
