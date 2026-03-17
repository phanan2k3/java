package Dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import Database.JDBCUntil;
import Model.LieuVacXin;
import Model.LoaiVacXin;

public class DaoLoaiVacXin implements Daointerface<LoaiVacXin> {

	@Override
	public boolean insert(LoaiVacXin t) {
		// TODO Auto-generated method stub
		return false;
	}

	@Override
	public boolean delete(LoaiVacXin t) {
		// TODO Auto-generated method stub
		return false;
	}

	@Override
	public boolean deleteall() {
		// TODO Auto-generated method stub
		return false;
	}

	@Override
	public boolean update(LoaiVacXin t) {
		// TODO Auto-generated method stub
		return false;
	}

	@Override
	public ArrayList<LoaiVacXin> selectAll() {
		ArrayList<LoaiVacXin> list = new ArrayList<LoaiVacXin>();
		try {
			Connection conn = JDBCUntil.getConnection();
			String sql = "select * from loaivacxin";
			PreparedStatement ps = conn.prepareStatement(sql);
			ResultSet rs=ps.executeQuery();
			while(rs.next())
			{
				String maLoaiVX=rs.getString("MaLoaiVX");
				String tenLoaiVX=rs.getString("TenLoaiVX");
				String nuocSX=rs.getString("NuocSX");
				int SoNgayTiemNhac=rs.getInt("SoNgayTiemNhac");
				
            
                LoaiVacXin lovx=new LoaiVacXin(maLoaiVX, tenLoaiVX, nuocSX, SoNgayTiemNhac);
                list.add(lovx);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	@Override
	public LoaiVacXin selectbyid(int t) {
		// TODO Auto-generated method stub
		return null;
	}

	
}
