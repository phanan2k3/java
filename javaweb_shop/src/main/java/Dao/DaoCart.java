package Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import org.apache.tomcat.util.threads.TaskQueue;

import Database.JDBCUntil;
import Entity.Cart;
import Entity.sanpham;

public class DaoCart implements DAOInterface<Cart> {

	public boolean insert(Cart t) {

		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "INSERT INTO `cart` ( `id_user`, `id_sanpham`, `img`, `ten`,`soluong` ,`gia`, `tong`) "
					+ "VALUES (?,?,?,?,?,?,?);";
			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setInt(1, t.getId_user());
			pst.setInt(2, t.getId_sanpham());
			pst.setString(3, t.getImg());
			pst.setString(4, t.getTen());
			pst.setInt(5, t.getSoluong());
			pst.setInt(6, t.getGia());
			pst.setInt(7, t.getTong());
			pst.executeUpdate();
			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return true;
	}

	public ArrayList<Cart> selectALL() {
		// TODO Auto-generated method stub
		return null;
	}

	public boolean delete(int T) {
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "DELETE FROM cart where id_cart=?";
			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setInt(1, T);
			pst.executeUpdate();

			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();

		}
		return true;
	}

	public Cart selectByidCART(Cart t) {
		Cart giohang = null;
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "select * from cart where id_user=?";

			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setInt(1, t.getId_cart());
			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
				int id_cart = rs.getInt("id_cart");
				int id_user = rs.getInt("id_user");
				int id_sanpham = rs.getInt("id_sanpham");
				String img = rs.getString("img");
				String ten = rs.getString("ten");
				int soluong = rs.getInt("soluong");
				int gia = rs.getInt("gia");
				int tong = rs.getInt("tong");
				giohang = new Cart(id_cart, id_user, id_sanpham, img, ten, soluong, gia, tong);

			}

			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return giohang;
	}

	public int demsoluong(int userId) {
		int total = 0;
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "SELECT COUNT(*) as total FROM `cart` WHERE id_user=?";
			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setInt(1, userId);
			ResultSet rs = pst.executeQuery();
			if (rs.next()) {
				total = rs.getInt("total");
			}
			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return total;
	}

	public ArrayList<Cart> selectByidcart(int t) {
		ArrayList<Cart> kq = new ArrayList<Cart>();
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "SELECT * FROM `cart` WHERE id_user=?";
			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setInt(1, t);
			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
				int id_cart = rs.getInt("id_cart");
				int id_user = rs.getInt("id_user");
				int id_sanpham = rs.getInt("id_sanpham");
				String img = rs.getString("img");
				String ten = rs.getString("ten");
				int soluong = rs.getInt("soluong");
				int gia = rs.getInt("gia");
				int tong = rs.getInt("tong");
				Cart giohang = new Cart(id_cart, id_user, id_sanpham, img, ten, soluong, gia, tong);
				kq.add(giohang);
			}
			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return kq;
	}

	public boolean deleleAll() {
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "DELETE FROM cart";
			PreparedStatement pst = conn.prepareStatement(sql);

			pst.executeUpdate();

			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();

		}
		return true;

	}

	public boolean update(Cart t) {
		// TODO Auto-generated method stub
		return false;
	}

	public boolean updateQuantity(int newQuantity, int id_cart) {
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "UPDATE `cart` SET `soluong` = ?, `tong` = (gia * ?) WHERE `id_cart` = ?";
			PreparedStatement pst = conn.prepareStatement(sql);

			pst.setInt(1, newQuantity);
			pst.setInt(2, newQuantity); // Giả sử bạn muốn đặt cả `soluong` và `tong` dựa trên `newQuantity`
			pst.setInt(3, id_cart);

			int rowsAffected = pst.executeUpdate();

			JDBCUntil.closeConnection(conn);

			return rowsAffected > 0;
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}

	@Override
	public Cart selectByid(int t) {
		// TODO Auto-generated method stub
		return null;
	}

	public List<Cart> selectsanphambyid(ArrayList<Cart> danhsach) {
		List<Cart> product = new ArrayList<>();
		try {
			if (danhsach.size() > 0) {
				for (Cart kq : danhsach) {
					Connection conn = JDBCUntil.getConnection();
					String sql = "select * from sanpham where `id_sanpham` = ?";

					PreparedStatement pst = conn.prepareStatement(sql);
					pst.setInt(1, kq.getId_sanpham());
					ResultSet rs = pst.executeQuery();
					while (rs.next()) {

						Cart giohang = new Cart();
						giohang.setId_sanpham(rs.getInt("id_sanpham"));
						giohang.setTen(rs.getString("ten"));
						giohang.setGia(rs.getInt("gia"));
						giohang.setImg(rs.getString("img"));
                        giohang.setSoluong(kq.getSoluong());
						product.add(giohang);

					}
					JDBCUntil.closeConnection(conn);
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return product; // Return the correct list type
	}
  public int tongtien(ArrayList<Cart> danhsach)
  {
	  int sum=0;
	  try {
			if (danhsach.size() > 0) {
				for (Cart kq : danhsach) {
					Connection conn = JDBCUntil.getConnection();
					String sql = "select * from sanpham where `id_sanpham` = ?";

					PreparedStatement pst = conn.prepareStatement(sql);
					pst.setInt(1, kq.getId_sanpham());
					ResultSet rs = pst.executeQuery();
					while (rs.next()) {
						int gia=rs.getInt("gia");
						int soluong=kq.getSoluong();
						sum=sum+(gia*soluong);
                
					}
					JDBCUntil.closeConnection(conn);
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
	  return sum;
  }
  public int tongtiensp(ArrayList<Cart> danhsach)
  {
	  int sum=0;
	  try {
			if (danhsach.size() > 0) {
				for (Cart kq : danhsach) {
					Connection conn = JDBCUntil.getConnection();
					String sql = "select * from sanpham where `id_sanpham` = ?";

					PreparedStatement pst = conn.prepareStatement(sql);
					pst.setInt(1, kq.getId_sanpham());
					ResultSet rs = pst.executeQuery();
					while (rs.next()) {
						int gia=rs.getInt("gia");
						int soluong=kq.getSoluong();
						sum+=gia*soluong;
                
					}
					JDBCUntil.closeConnection(conn);
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
	  return sum;
  }
}
