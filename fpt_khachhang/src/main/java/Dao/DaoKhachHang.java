package Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.sql.Date;

import Database.JDBCUntil;
import Model.KhachHang;


public class DaoKhachHang implements Daointerface<KhachHang> {

	@Override
	public boolean insert(KhachHang t) {
		// TODO Auto-generated method stub
		return false;
	}

	@Override
	public boolean delete(KhachHang t) {
		// TODO Auto-generated method stub
		return false;
	}

	@Override
	public boolean deleteall() {
		// TODO Auto-generated method stub
		return false;
	}

	@Override
	public boolean update(KhachHang t) {
		// TODO Auto-generated method stub
		return false;
	}

	@Override
	public ArrayList<KhachHang> selectAll() {
		ArrayList<KhachHang> list = new ArrayList<KhachHang>();
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "select * from khachhang";
			PreparedStatement ps = conn.prepareStatement(sql);
			ResultSet rs=ps.executeQuery();
			while(rs.next())
			{
				String maKH=rs.getString("MaKH");
				String HoTen=rs.getString("HoTen");
				Date NgaySinh = rs.getDate("Ngay Sinh");
				String CMND = rs.getString("CMND");
				int sodt=rs.getInt("SoDT");
				String DiaChi=rs.getString("DiaChi");
				String Email = rs.getString("Email");
				
            
                KhachHang kh=new KhachHang(maKH, HoTen, NgaySinh,CMND, sodt, DiaChi, Email );
                list.add(kh );
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	@Override
	public KhachHang selectbyid(int t) {
		// TODO Auto-generated method stub
		return null;
	}

	

}
