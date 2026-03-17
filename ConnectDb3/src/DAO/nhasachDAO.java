package DAO;

import java.util.ArrayList;

import model.nhasach;

public class nhasachDAO implements DAOInterface<nhasach> {
	
	public static nhasachDAO getInstance() {
		return new nhasachDAO();
	}

	@Override
	public int insert(nhasach t) {
		// TODO Auto-generated method stub
		return 0;
	}

	@Override
	public int update(nhasach t) {
		// TODO Auto-generated method stub
		return 0;
	}

	@Override
	public int delete(nhasach t) {
		// TODO Auto-generated method stub
		return 0;
	}

	@Override
	public ArrayList<nhasach> selectAll() {
		// TODO Auto-generated method stub
		return null;
	}

	@Override
	public nhasach selectById(nhasach t) {
		// TODO Auto-generated method stub
		return null;
	}

	@Override
	public ArrayList<nhasach> selectByCondition(String condition) {
		// TODO Auto-generated method stub
		return null;
	}
	
	

}
