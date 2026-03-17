package java_11;

import java.util.Scanner;

public class vidu {
	public static void main(String[] args) {
		int a,b;
		Scanner sc = new Scanner(System.in);
		System.out.println("Nhap vao a = " );
		a = sc.nextInt();
		System.out.println("Nhap vao b = ");
		b = sc.nextInt();
		
		int tong = a + b;
		System.out.println(a + " + " + b + " = " + tong);
		
		int hieu = a - b;
		System.out.println(a + " - " + b + " = " + hieu);
		
		int nhan = a * b;
		System.out.println(a + " * " + b + " = " + nhan);
//		ep kieu
		float chiakhongdu = (float)a / b;
		System.out.println(a + " / " + b + " = " + chiakhongdu);
		
		int chiacodu = a % b;
		System.out.println(a + " % " + b + " = " + chiacodu);
	} 

}
