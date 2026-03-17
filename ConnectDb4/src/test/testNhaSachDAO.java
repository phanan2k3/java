package test;

import java.util.Iterator;

import DAO.nhasachDAO;
import model.nhasach;

public class testNhaSachDAO {

	public static void main(String[] args) {
		//TEST INSERT
		nhasach sach1 = new nhasach("LTJV", "Lap trinh java", 50000, 2025);
		nhasach sach2 = new nhasach("LTC", "Lap trinh C", 70000, 2030);
		
		nhasachDAO.getInstance().insert(sach1);
//		
		//chen ca 10 du lieu
//		for (int i = 0; i < 10; i++) {
//			nhasach sach = new nhasach("LT" + i, "Lap trinh " + i, 70000, 2030);
//		
//			nhasachDAO.getInstance().insert(sach);
//		}
		
		//TERST UPDATE
//		nhasach sach2 = new nhasach("LTC", "Lap trinh C", 70000, 2030);
//		nhasachDAO.getInstance().update(sach3);
	}
}
