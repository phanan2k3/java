package test;

import java.sql.Connection;
import java.sql.Statement;

import database.JDBCUtil;

public class testJDBC {
	public static void main(String[] args) {
		Connection connection = JDBCUtil.getConnection();
		
		
		try {
			// B1. tao ket noi
			JDBCUtil.printInfo(connection);

			// B2. tao mot statement
			Statement st = connection.createStatement();
			// B3. Thuc thi mot cau lenh SQL
			 String sql = "INSERT INTO students (name, lop, ngaysinh) VALUES ('Phuong', '20YL', '2003-09-08')";

			
			int check = st.executeUpdate(sql);
			// B4. Xu ly ket qua
			if(check > 0) {
				System.out.println("Them du lieu thanh cong");
			}else {
				System.out.println("Them du lieu that bai");
			}
			// ngat ket noi
			JDBCUtil.closeConnecttion(connection);
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

}
