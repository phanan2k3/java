package Dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import Database.JDBCUntil;
import Model.KhachHang;
import Model.TiemChung;

public class DaoTiemChung implements Daointerface<TiemChung> {

	@Override
	public boolean insert(TiemChung t) {
		// TODO Auto-generated method stub
		return false;
	}

	@Override
	public boolean delete(TiemChung t) {
		// TODO Auto-generated method stub
		return false;
	}

	@Override
	public boolean deleteall() {
		// TODO Auto-generated method stub
		return false;
	}

	@Override
	public boolean update(TiemChung t) {
		// TODO Auto-generated method stub
		return false;
	}

	@Override
	public ArrayList<TiemChung> selectAll() {
		ArrayList<TiemChung> list = new ArrayList<TiemChung>();
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "select * from timechung";
			PreparedStatement ps = conn.prepareStatement(sql);
			ResultSet rs=ps.executeQuery();
			while(rs.next())
			{
				String maTC=rs.getString("MaTC");
				String maKH=rs.getString("MaKH");
				String maLieuVX=rs.getString("MaLieuVX");
				Date NgayTiem = rs.getDate("NgayTiem");
				Date NgayNhacHen = rs.getDate("NgayNhacHen");
				String SucKhoeSauTiem=rs.getString("SucKhoeSauTiem");
				String Email = rs.getString("DanhGia");
				
            
                TiemChung tc=new TiemChung(maTC,maKH, maLieuVX, NgayTiem, NgayNhacHen, SucKhoeSauTiem, Email );
                list.add(tc );
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	@Override
	public TiemChung selectbyid(int t) {
		// TODO Auto-generated method stub
		return null;
	}

	
}
