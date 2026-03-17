package Dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import Database.JDBCUntil;
import Entity.Danhmuc;
import Entity.sanpham;

public class DaoSanpham implements DAOInterface<sanpham> {

	public boolean insert(sanpham t) {
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "INSERT INTO sanpham (ten,gia,img,mota,id_danhmuc) VALUES (?,?,?,?,?);";
			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setString(1, t.getTen());
			pst.setInt(2, t.getGia());
			pst.setString(3, t.getImg());
			pst.setString(4, t.getMota());
			pst.setInt(5, t.getId_danhmuc());
			pst.executeUpdate();
			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return true;
	}

	public ArrayList<sanpham> selectALL() {
		ArrayList<sanpham> ketqua = new ArrayList<sanpham>();

		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "select * from sanpham";

			PreparedStatement pst = conn.prepareStatement(sql);
			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
				int id = rs.getInt("id_sanpham");
				String ten = rs.getString("ten");
				int gia = rs.getInt("gia");
				String img = rs.getString("img");
				String mota = rs.getString("mota");
				int id_danhmuc = rs.getInt("id_danhmuc");
				sanpham sp = new sanpham(id, ten, gia, img, mota, id_danhmuc);
				ketqua.add(sp);
			}

			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();
		}

		return ketqua;
	}

	public ArrayList<sanpham> timkiem(String key) {
		ArrayList<sanpham> danhsach = new ArrayList<sanpham>();
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "SELECT * FROM sanpham WHERE ten LIKE ?";
			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setString(1, "%" + key + "%");
			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
				int id = rs.getInt("id_sanpham");
				String ten = rs.getString("ten");
				int gia = rs.getInt("gia");
				String img = rs.getString("img");
				String mota = rs.getString("mota");
				int id_danhmu = rs.getInt("id_danhmuc");
				sanpham sp = new sanpham(id,ten, gia, img, mota, id_danhmu);
				danhsach.add(sp);
			}
			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return danhsach;
	}

	public boolean delete(int T) {
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "DELETE FROM sanpham WHERE `id_sanpham` = ?";
			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setInt(1, T);
			pst.executeUpdate();
			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return true;
	}

	public sanpham selectByid(int t) {
		sanpham sp=null;
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "select * from sanpham where `id_sanpham` = ?";

			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setInt(1, t);
			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
				int id = rs.getInt("id_sanpham");
				String ten = rs.getString("ten");
				int gia = rs.getInt("gia");
				String img = rs.getString("img");
				String mota = rs.getString("mota");
				int id_danhmu = rs.getInt("id_danhmuc");
				sp = new sanpham(id, ten, gia, img, mota, id_danhmu);
			
			}

			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return sp;
	}

	public sanpham selectByiddanhmuc(int t) {
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "select * from sanpham where `id_danhmuc` = ?";

			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setInt(1, t);
			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
				int id = rs.getInt("id_sanpham");
				String ten = rs.getString("ten");
				int gia = rs.getInt("gia");
				String img = rs.getString("img");
				String mota = rs.getString("mota");
				int id_danhmu = rs.getInt("id_danhmuc");
				sanpham sp = new sanpham(id, ten, gia, img, mota, id_danhmu);
				return sp;
			}

			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();
		}

		return null;
	}

	public ArrayList<sanpham> selectByiddanhmucindex(int t) {
		ArrayList<sanpham> danhsach = new ArrayList<sanpham>();
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "select * from sanpham where `id_danhmuc` = ?";

			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setInt(1, t);
			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
				int id = rs.getInt("id_sanpham");
				String ten = rs.getString("ten");
				int gia = rs.getInt("gia");
				String img = rs.getString("img");
				int id_danhmu = rs.getInt("id_danhmuc");
				sanpham sp = new sanpham(id, ten, gia, img,id_danhmu);
				danhsach.add(sp);
			}

			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();
		}

		return danhsach;
	}
	

	public boolean deleleAll() {
		// TODO Auto-generated method stub
		return false;
	}

	public boolean update(sanpham t) {
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "UPDATE `sanpham`" + " SET `ten` = ?," + " `gia` = ?," + " `img` = ?, " + "`mota` = ?,"
					+ " `id_danhmuc` = ?" + " WHERE `id_sanpham` = ?;";
			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setString(1, t.getTen());
			pst.setInt(2, t.getGia());
			pst.setString(3, t.getImg());
			pst.setString(4, t.getMota());
			pst.setInt(5, t.getId_danhmuc());
			pst.setInt(6, t.getId_sanpham());
			pst.executeUpdate();
			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return true;
	}



	public sanpham selectByid_chitetsanpham(int t) {
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "select * from sanpham where `id_sanpham` = ?";

			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setInt(1, t);
			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
				int id = rs.getInt("id_sanpham");
				String ten = rs.getString("ten");
				int gia = rs.getInt("gia");
				String img = rs.getString("img");
				String mota = rs.getString("mota");
				int id_danhmu = rs.getInt("id_danhmuc");
				sanpham sp = new sanpham(id, ten, gia, img, mota, id_danhmu);
				return sp;
			}

			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();
		}

		return null;
	}
	public int demsoluong() {
		int total = 0;
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "SELECT COUNT(*) AS soluong"
					+ "	FROM sanpham";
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
	public ArrayList<sanpham> selectsanphamcungoai(int iddm, int idsp) {
		ArrayList<sanpham> ketqua = new ArrayList<sanpham>();

		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "SELECT * FROM sanpham WHERE id_danhmuc = ? AND id_sanpham <> ?";

			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setInt(1, iddm);
			pst.setInt(2,idsp);
			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
				int id = rs.getInt("id_sanpham");
				String ten = rs.getString("ten");
				int gia = rs.getInt("gia");
				String img = rs.getString("img");
				String mota = rs.getString("mota");
				int id_danhmu = rs.getInt("id_danhmuc");
				sanpham sp = new sanpham(id,ten, gia, img, mota, id_danhmu);
				ketqua.add(sp);
			}

			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();
		}

		return ketqua;
	}
	
}
