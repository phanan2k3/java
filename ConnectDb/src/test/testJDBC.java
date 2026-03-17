package test;

import java.sql.Connection;
import database.JDBCUtil;

public class testJDBC {
	public static void main(String[] args) {
		Connection connection = JDBCUtil.getConnection();
		
		JDBCUtil.printInfo(connection);
		
		JDBCUtil.closeConnecttion(connection);
		
		
		
	}

}
