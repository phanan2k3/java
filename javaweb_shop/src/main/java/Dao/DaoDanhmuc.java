package Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import ControllerUsersanpham.danhmuc;
import Database.JDBCUntil;
import Entity.Bill;
import Entity.Danhmuc;

public class DaoDanhmuc implements DAOInterface<Danhmuc> {

	public boolean insert(Danhmuc t) {
		try {
			// kết nối database
			Connection conn = JDBCUntil.getConnection();
			// câu lệnh thêm
			String sql = "INSERT INTO `danhmuc` (`ten`) VALUES (?);";
			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setString(1, t.getTen());
			pst.executeUpdate();

			JDBCUntil.closeConnection(conn);

		} catch (Exception e) {
			e.printStackTrace();
		}
		return true;
	}

	public ArrayList<Danhmuc> selectALL() {
		ArrayList<Danhmuc> danhsach = new ArrayList<Danhmuc>();

		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "select * from danhmuc";

			PreparedStatement pst = conn.prepareStatement(sql);
			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
				int id = rs.getInt("id_danhmuc");
				String ten = rs.getString("ten");
				Danhmuc danhmuc = new Danhmuc(id, ten);
				danhsach.add(danhmuc);
			}

			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return danhsach;
	}
	public ArrayList<Danhmuc> selectindex() {
		ArrayList<Danhmuc> danhsach = new ArrayList<Danhmuc>();

		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "select * from danhmuc";

			PreparedStatement pst = conn.prepareStatement(sql);
			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
				int id = rs.getInt("id_danhmuc");
				String ten = rs.getString("ten");
				Danhmuc danhmuc = new Danhmuc(id, ten);
				danhsach.add(danhmuc);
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
			String sql = "DELETE FROM danhmuc WHERE `id_danhmuc` = ?";
			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setInt(1, t);
			pst.executeUpdate();
			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return true;
	}


	public Danhmuc selectByid(int t) {
		Danhmuc danhmuc=null;

		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "select * from danhmuc where `id_danhmuc` = ?";

			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setInt(1, t);
			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
				int id = rs.getInt("id_danhmuc");
				String ten = rs.getString("ten");
				danhmuc = new Danhmuc(id, ten);
			
			}

			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			// TODO: handle exception
		}
		return danhmuc;
	}
//	public ArrayList<Danhmuc> selectByid_danhmuc(int t) {
//		ArrayList<Danhmuc> danhsach = new ArrayList<Danhmuc>();
//
//		try {
//			Connection conn = JDBCUntil.getConnection();
//			String sql = "select * from danhmuc where `id_danhmuc` = ?";
//
//			PreparedStatement pst = conn.prepareStatement(sql);
//			pst.setInt(1, t);
//			ResultSet rs = pst.executeQuery();
//			while (rs.next()) {
//				int id = rs.getInt("id_danhmuc");
//				String ten = rs.getString("ten");
//				Danhmuc danhmuc = new Danhmuc(id, ten);
//				danhsach.add(danhmuc);
//			}
//
//			JDBCUntil.closeConnection(conn);
//		} catch (Exception e) {
//			// TODO: handle exception
//		}
//		return null;
//	}

	public boolean deleleAll() {
		// TODO Auto-generated method stub
		return false;
	}

	
	public boolean update(Danhmuc t) {
		// TODO Auto-generated method stub
		try {
			Connection conn=JDBCUntil.getConnection();
		    String sql = "UPDATE `danhmuc` SET `ten` = ? WHERE id_danhmuc = ?";
			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setString(1, t.getTen());
			pst.setInt(2, t.getId_danhmuc());
			pst.executeUpdate();
			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return true;
	}
	public int demsoluong() {
		int total = 0;
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "SELECT COUNT(*) AS soluong"
					+ "	FROM danhmuc";
			PreparedStatement pst = conn.prepareStatement(sql);
			ResultSet rs = pst.executeQuery();
			if (rs.next()) {
				total = rs.getInt("soluong");
			}
			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return total;
	}

}
