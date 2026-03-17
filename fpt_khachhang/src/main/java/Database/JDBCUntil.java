package Database;


import java.sql.Connection;
import java.sql.DatabaseMetaData;
import java.sql.DriverManager;
import java.sql.SQLException;

public class JDBCUntil {
    public static Connection getConnection() {
        Connection connection = null;
       
        try {
            // Đăng ký MySQL Driver với DriverManager
            Class.forName("com.mysql.cj.jdbc.Driver");

            String url = "jdbc:mysql://localhost:3306/fpt_khachhang";
            String username = "root";
            String password = "";

            // Tạo kết nối
            connection = DriverManager.getConnection(url, username, password);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return connection;
    }

    public static void closeConnection(Connection connection) {
        try {
            if (connection != null) {
                connection.close();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public static void printDatabaseInfo(Connection connection) {
        try {
            if (connection != null) {
                DatabaseMetaData metaData = connection.getMetaData();
                System.out.println("Database Name: " + metaData.getDatabaseProductName());
                System.out.println("Database Version: " + metaData.getDatabaseProductVersion());
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
