package java_16;

import java.util.Scanner;

public class baitapvemath {
	public static void main(String[] args) {
		double r, dienTich, chuVi;
		Scanner sc = new Scanner(System.in);
		System.out.println("Nhap ban kinh r: ");
		r = sc.nextDouble();
		
		//tinh chu vi hinh tron
		chuVi = 2 * Math.PI * r;
		System.out.println("Chu vi = " + chuVi);
		//su dung ham lam tron
		System.out.println("Chu vi = " + Math.round(chuVi));
		//lay con so phia sau
		System.out.println("Chu vi = " + Math.round(chuVi*100.0)/100.0);
		
		
		//tinh dien tich hinh tron
		dienTich = Math.PI * Math.pow(r, 2);
		System.out.println("Dien tich = " + dienTich);
		System.out.println("Chu vi = " + Math.round(dienTich));
		System.out.println("Chu vi = " + Math.round(dienTich*100.0/100.0));
	}
}
