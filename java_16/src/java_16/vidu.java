package java_16;

import java.util.Scanner;

public class vidu {
	public static void main(String[] args) {
		double a,b;
		Scanner sc = new Scanner(System.in);
		System.out.println("Nhap so a: ");
		a = sc.nextDouble();
		System.out.println("Nhap so b: ");
		b = sc.nextDouble();
		//khai bao bien math
		
		// ham tri tuyet doi
		
		System.out.println("|a| = " + Math.abs(a));
		//ham tim min
		System.out.println("min(a,b) = " + Math.min(a, b));
		//ham tim max
		System.out.println("max(a,b) = " + Math.max(a, b));
		//ham tim ceil
		System.out.println("ceil(a) = " + Math.ceil(a));
		//ham floor
		System.out.println("floor(a) = " + Math.floor(a));
		//ham can bac hai
		System.out.println("sqrt(a) = " + Math.sqrt(a));
		//ham tinh a^b
		System.out.println("pow(a,b) = " + Math.pow(a,b));
				
	}
}
