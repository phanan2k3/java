package Dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.Collection;

import ControllerLogin.dangky;
import Database.JDBCUntil;
import Entity.User;
import Entity.sanpham;

public class DAOUser implements DAOInterface<User> {

	// thêm người 
	public boolean insert(User t) {
		try {
			// kết nối cơ sở dữ liệu
			Connection conn=JDBCUntil.getConnection();
			// thực hiện caau lệnh sql
			String sql="INSERT INTO `taikhoan` (`ten`, `diachi`, `sdt`, `email`, `password`, `ngaysinh`,`role`) "
					+ "VALUES (?,?,?,?,?,?,?);";
			PreparedStatement pst=conn.prepareStatement(sql);
			pst.setString(1, t.getten());
			pst.setString(2, t.getDiachi());
			pst.setString(3, t.getSdt());
			pst.setString(4, t.getEmail());
			pst.setString(5, t.getPassword());
			pst.setDate(6, t.getNgaysinh());
			pst.setInt(7, t.getRole());
			pst.executeUpdate();
			
			// đóng csdl
			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return true;
	}
	// kiểm tra số điện thoại
	public boolean kiemtrasdt(String sdt)
	{
		boolean user=false;
		try {
			Connection conn=JDBCUntil.getConnection();
			String sql="select * from taikhoan where sdt=?";
			PreparedStatement pst=conn.prepareStatement(sql);
			pst.setString(1,sdt);
			ResultSet rs=pst.executeQuery();
			while (rs.next())
			{
				return true;
			}
			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
		  e.printStackTrace();
		}
		return user;
	}
	// kiểm tra số email
	public boolean kiemtraemail(String email)
	{
		boolean user=false;
		try {
			Connection conn=JDBCUntil.getConnection();
			String sql="select * from taikhoan where email=?";
			PreparedStatement pst=conn.prepareStatement(sql);
			pst.setString(1,email);
			ResultSet rs=pst.executeQuery();
			while (rs.next())
			{
				return true;
			}
			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
		  e.printStackTrace();
		}
		return user;
	}
	
	// 
	public User selectemailandmatkhau(User t)
	{
		  User ketqua=null;
		try {
			Connection conn=JDBCUntil.getConnection();
			String sql="select * from taikhoan where email=? and password =?";
			PreparedStatement pst=conn.prepareStatement(sql);
			pst.setString(1, t.getEmail());
			pst.setString(2, t.getPassword());
            ResultSet rs=pst.executeQuery();
            while(rs.next())
            {
            	int id_user=rs.getInt("id_user");
            	String ten=rs.getString("ten");
            	String diachi=rs.getString("diachi");
            	String sdt=rs.getString("sdt");
            	String email=rs.getString("email");
            	String mk=rs.getString("password");
            	Date ngaysinh=rs.getDate("ngaysinh");
            	int role = rs.getInt("role");
            	ketqua=new User(id_user,ten, diachi, sdt, email, mk, ngaysinh,role);
            }
			
		} catch (Exception e) {
			// TODO: handle exception
		}
		return ketqua;
	}
	
	public ArrayList<User> selectALL() {
		ArrayList<User> danhsach=new ArrayList<User>();
		try {
			Connection conn=JDBCUntil.getConnection();
			String sql="select * from taikhoan ";
			PreparedStatement pst=conn.prepareStatement(sql);
			ResultSet rs=pst.executeQuery();
			while (rs.next())
			{
				int id_user=rs.getInt("id_user");
            	String ten=rs.getString("ten");
            	String diachi=rs.getString("diachi");
            	String sdt=rs.getString("sdt");
            	String email=rs.getString("email");
            	String mk=rs.getString("password");
            	Date ngaysinh=rs.getDate("ngaysinh");
            	int role = rs.getInt("role");
            	User user=new User(id_user,ten, diachi, sdt, email, mk, ngaysinh,role);
			    danhsach.add(user);
			}
			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return danhsach;
	}

	public boolean delete(int t) {
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "DELETE FROM taikhoan WHERE `id_user` = ?";
			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setInt(1, t);
			pst.executeUpdate();
			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return true;
	}
	
	public User selectByid(int t) {
		User nguoi=null;
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "select * from taikhoan where `id_user` = ?";

			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setInt(1, t);
			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
				int id_user=rs.getInt("id_user");
            	String ten=rs.getString("ten");
            	String diachi=rs.getString("diachi");
            	String sdt=rs.getString("sdt");
            	String email=rs.getString("email");
            	String mk=rs.getString("password");
            	Date ngaysinh=rs.getDate("ngaysinh");
            	int role = rs.getInt("role");
            	nguoi=new User(id_user,ten, diachi, sdt, email, mk, ngaysinh,role);
				
			}

			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();
		}

		return nguoi;
	}

	public boolean deleleAll() {
		// TODO Auto-generated method stub
		return false;
	}

	public boolean update(User t) {
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "UPDATE `taikhoan` SET `ten` = ?,"
					+ " `diachi` = ?,"
					+ " `sdt` = ?,"
					+ " `email` = ?,"
					+ " `password` = ?,"
					+ " `ngaysinh` = ?"
					+ "  WHERE `id_user` = ?";
			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setString(1, t.getten());
			pst.setString(2, t.getDiachi());
			pst.setString(3, t.getSdt());
			pst.setString(4, t.getEmail());
			pst.setString(5, t.getPassword());
			pst.setDate(6, t.getNgaysinh());
			pst.setInt(7, t.getId_user());
			pst.executeUpdate();
			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return true;
	}
	public ArrayList<User> timkiem(String key) {
		ArrayList<User> danhsach = new ArrayList<User>();
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "SELECT * FROM taikhoan WHERE ten LIKE ?";
			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setString(1, "%" + key + "%");
			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
				int id_user=rs.getInt("id_user");
            	String ten=rs.getString("ten");
            	String diachi=rs.getString("diachi");
            	String sdt=rs.getString("sdt");
            	String email=rs.getString("email");
            	String mk=rs.getString("password");
            	Date ngaysinh=rs.getDate("ngaysinh");
            	int role = rs.getInt("role");
            	User user=new User(id_user,ten, diachi, sdt, email, mk, ngaysinh,role);
			    danhsach.add(user);
			}
			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return danhsach;
	}
	public int demsoluong() {
		int total = 0;
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "SELECT COUNT(*) AS sinhvien"
					+ "	FROM taikhoan";
			PreparedStatement pst = conn.prepareStatement(sql);
			ResultSet rs = pst.executeQuery();
			if (rs.next()) {
				total = rs.getInt("sinhvien");
			}
			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return total;
	}
	public boolean update_useradmin(User t) {
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "UPDATE `taikhoan` SET `ten` = ?,"
					+ " `diachi` = ?,"
					+ " `sdt` = ?,"
					+ " `email` = ?,"
					+ " `password` = ?,"
					+ " `ngaysinh` = ?,"
					+ " `role` = ?"
					+ "  WHERE `id_user` = ?";
			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setString(1, t.getten());
			pst.setString(2, t.getDiachi());
			pst.setString(3, t.getSdt());
			pst.setString(4, t.getEmail());
			pst.setString(5, t.getPassword());
			pst.setDate(6, t.getNgaysinh());
			pst.setInt(7, t.getRole());
			pst.setInt(8, t.getId_user());
			pst.executeUpdate();
			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return true;
	}
}

