package Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import Database.JDBCUntil;
import Entity.Bill;
import Entity.sanpham;

public class DaoBill implements DAOInterface<Bill> {

	public boolean insert(Bill t) {
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "INSERT INTO `bill` (`tenbill`, `diachibill`, `billsdt`, `billpttt`, `ngaydathang`,`soluong`,`tongbill`,`id_user`,`trangthai`)"
					+ " VALUES (?,?,?,?,?,?,?,?,?);";
			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setString(1, t.getTen());
			pst.setString(2, t.getDiachi());
			pst.setString(3, t.getSdt());
			pst.setString(4, t.getPttt());
			pst.setString(5, t.getNagydathang());
			pst.setInt(6, t.getSoluong());
			pst.setInt(7, t.getTongbill());
			pst.setInt(8, t.getId_user());
			pst.setString(9, t.getTrangthai());
			pst.executeUpdate();
			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return true;
	}

	public ArrayList<Bill> selectALL() {
		ArrayList<Bill> danhsach=new ArrayList<Bill>();
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "select * from bill ";

			PreparedStatement pst = conn.prepareStatement(sql);
		
			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
	
				int id_bill=rs.getInt("idbill");
				String ten=rs.getString("tenbill");
				String diachibill=rs.getString("diachibill");
				String  billsdt=rs.getString("billsdt"); 
				String billpttt=rs.getString("billpttt"); 
				String ngaydathang=rs.getString("ngaydathang"); 
				int soluong=rs.getInt("soluong");
				int tongbill=rs.getInt("tongbill");
				int id_user=rs.getInt("id_user");
				String  trangthai=rs.getString("trangthai"); 
				Bill bill=new Bill(id_bill, ten, diachibill, billsdt, billpttt, ngaydathang, tongbill, soluong, id_user, id_user, trangthai) ;
				danhsach.add(bill);
			}

			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return danhsach;
	}

	public boolean delete(int T) {
		// TODO Auto-generated method stub
		return false;
	}
	
	public int demsoluong() {
		int total = 0;
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "SELECT COUNT(*) AS soluong"
					+ "	FROM bill";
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

	public Bill selectByid(int t) {
		Bill bill=null;
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "select * from bill where `idbill"
					+ "` = ?";

			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setInt(1, t);
			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
	
				int id_bill=rs.getInt("idbill");
				String ten=rs.getString("tenbill");
				String diachibill=rs.getString("diachibill");
				String  billsdt=rs.getString("billsdt"); 
				String billpttt=rs.getString("billpttt"); 
				String ngaydathang=rs.getString("ngaydathang"); 
				int soluong=rs.getInt("soluong");
				int tongbill=rs.getInt("tongbill");
				int id_user=rs.getInt("id_user");
				String  trangthai=rs.getString("trangthai"); 
				bill=new Bill(id_bill, ten, diachibill, billsdt, billpttt, ngaydathang, tongbill, soluong, id_user, id_user, trangthai) ;
				
			}

			JDBCUntil.closeConnection(conn);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return bill;
	}
	public ArrayList<Bill> selectByid_order(int t) {
		ArrayList<Bill> danhsach=new ArrayList<Bill>();
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "select * from bill where `id_user` = ?";

			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setInt(1, t);
			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
	
				int id_bill=rs.getInt("idbill");
				String ten=rs.getString("tenbill");
				String diachibill=rs.getString("diachibill");
				String  billsdt=rs.getString("billsdt"); 
				String billpttt=rs.getString("billpttt"); 
				String ngaydathang=rs.getString("ngaydathang"); 
				int soluong=rs.getInt("soluong");
				int tongbill=rs.getInt("tongbill");
				int id_user=rs.getInt("id_user");
				String  trangthai=rs.getString("trangthai"); 
				Bill bill=new Bill(id_bill, ten, diachibill, billsdt, billpttt, ngaydathang, tongbill, soluong, id_user, id_user, trangthai) ;
				danhsach.add(bill);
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

	public boolean update(Bill t) {
		// TODO Auto-generated method stub
				try {
					Connection conn=JDBCUntil.getConnection();
				    String sql = "UPDATE `bill` SET `trangthai` = ? WHERE `idbill` =?";
					PreparedStatement pst = conn.prepareStatement(sql);
					pst.setString(1, t.getTrangthai());
					pst.setInt(2, t.getId_bill());
					pst.executeUpdate();
					JDBCUntil.closeConnection(conn);
				} catch (Exception e) {
					e.printStackTrace();
				}
				return true;
	}
	

	

}
