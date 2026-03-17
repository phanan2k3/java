package DAO;

import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

import database.JDBCUtil;
import model.nhasach;

public class nhasachDAO implements DAOInterface<nhasach> {

	public static nhasachDAO getInstance() {
		return new nhasachDAO();
	}

	@Override
	public int insert(nhasach t) {
		int ketQua = 0;
		try {
			// buoc 1 tao ket noi csdl
			Connection con = JDBCUtil.getConnection();
			// buoc 2 to ra dooi tuong statement
			Statement st = con.createStatement();
			// buoc 3 thuc thi cau lenh sql
			String sql = "INSERT INTO nhasach (id, tenSach, giaBan, namXuatBan)" + "VALUES ('" + t.getId() + "', '"
					+ t.getTenSach() + "', '" + t.getGiaBan() + "', '" + t.getNamXuatBan() + "')";

			ketQua = st.executeUpdate(sql);

			System.out.println("Ban da thuc thi: " + sql);
			System.out.println("Co " + ketQua + "Dong bi thay doi! ");

			// Buoc 5
			JDBCUtil.closeConnecttion(con);

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return ketQua;
	}

	@Override
	public int update(nhasach t) {
		int ketQua = 0;
		try {
			// buoc 1 tao ket noi csdl
			Connection con = JDBCUtil.getConnection();
			// buoc 2 to ra dooi tuong statement
			Statement st = con.createStatement();
			// buoc 3 thuc thi cau lenh sql
			String sql = "UPDATE nhasach" +
						"SET " +
					"tenSach = '" + t.getTenSach() + "'" +
					"giaBan = " + t.getGiaBan() +  
					"tenSach = '" + t.getNamXuatBan() + 
					"WHERE = '" + t.getId() + "'" ;
			ketQua = st.executeUpdate(sql);

			System.out.println("Ban da thuc thi: " + sql);
			System.out.println("Co " + ketQua + "Dong bi thay doi! ");

			// Buoc 5
			JDBCUtil.closeConnecttion(con);

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return ketQua;
	}

	@Override
	public int delete(nhasach t) {
		// TODO Auto-generated method stub
		return 0;
	}

	@Override
	public ArrayList<nhasach> selectAll() {
		// TODO Auto-generated method stub
		return null;
	}

	@Override
	public nhasach selectById(nhasach t) {
		// TODO Auto-generated method stub
		return null;
	}

	@Override
	public ArrayList<nhasach> selectByCondition(String condition) {
		// TODO Auto-generated method stub
		return null;
	}

}
