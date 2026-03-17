package java_09;

import java.util.Scanner;

public class Nhapdulieutubanphim {
	public static void main(String[] args) {
		Scanner sc = new Scanner(System.in);
//		CHUOI
		System.out.println("Nhap vao ho va tên: ");
		String hoVaTen = sc.nextLine();
//		
		System.out.println("Nhap ma sinh vien: ");
		long maSinhVien = sc.nextLong();
		
		System.out.println("Diem trung binh: ");
		float diemThi = sc.nextFloat();
		
		System.out.println("---------------");
		System.out.println("Ho va ten: " + hoVaTen);
		System.out.println("Ma sinh vien: " + maSinhVien);
		System.out.println("Diem trung binh: " + diemThi);
		
	}
}
