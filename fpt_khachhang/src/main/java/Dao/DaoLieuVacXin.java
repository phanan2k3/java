package Dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import Database.JDBCUntil;
import Model.LieuVacXin;
import Model.TiemChung;

public class DaoLieuVacXin implements Daointerface<LieuVacXin> {

	@Override
	public boolean insert(LieuVacXin t) {
		// TODO Auto-generated method stub
		return false;
	}

	@Override
	public boolean delete(LieuVacXin t) {
		// TODO Auto-generated method stub
		return false;
	}

	@Override
	public boolean deleteall() {
		// TODO Auto-generated method stub
		return false;
	}

	@Override
	public boolean update(LieuVacXin t) {
		// TODO Auto-generated method stub
		return false;
	}

	@Override
	public ArrayList<LieuVacXin> selectAll() {
		ArrayList<LieuVacXin> list = new ArrayList<LieuVacXin>();
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "select * from lieuvacxin";
			PreparedStatement ps = conn.prepareStatement(sql);
			ResultSet rs=ps.executeQuery();
			while(rs.next())
			{
				String maLieuVX=rs.getString("MaLieuVX");
				String soLo=rs.getString("SoLo");
				String maLoaiVX=rs.getString("MaLoaiVX");
				Date NgaySanXuat = rs.getDate("NgaySanXuat");
				Date NgayNhap = rs.getDate("NgayNhap");
				Date NgayHetHan = rs.getDate("NgayHetHan");
				
            
                LieuVacXin lvx=new LieuVacXin(maLieuVX, soLo,maLoaiVX,NgaySanXuat,NgayNhap,NgayHetHan );
                list.add(lvx);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	@Override
	public LieuVacXin selectbyid(int t) {
		// TODO Auto-generated method stub
		return null;
	}

	

}
