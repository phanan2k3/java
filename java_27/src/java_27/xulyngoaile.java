package java_27;

import java.util.Scanner;

public class xulyngoaile {
	public static void main(String[] args) {
		Scanner sc = new Scanner(System.in);
		int n = 0;
		try {
			System.out.println("Nhap so nguyen n: ");
			n = sc.nextInt();
		} catch (Exception e) {
			System.out.println("Nhap du lieu khong dung");
		} finally {
			System.out.println("Finally!");
		}
		System.out.println("Gia tri nhap la: " + n);
		System.out.println("Ket thuc chuong trinh");
	}
}
