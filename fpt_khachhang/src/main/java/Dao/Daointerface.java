package Dao;

import java.util.ArrayList;

public interface Daointerface<Object> {
	public boolean insert(Object t);
	public boolean delete(Object t);
	public boolean deleteall();
	public boolean update(Object t);
	public ArrayList<Object> selectAll();
	public Object selectbyid (int t);
}
