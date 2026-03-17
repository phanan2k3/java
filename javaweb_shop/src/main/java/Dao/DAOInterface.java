package Dao;

import java.util.ArrayList;

public interface DAOInterface<T> {
	public boolean insert(T t);

	public ArrayList<T> selectALL();

	public boolean delete(int T);

	public T selectByid(int  t);
	public boolean deleleAll();
	public boolean update(T t);
}
