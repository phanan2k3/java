package java_14;

import java.util.Scanner;

public class vidu {
	public static void main(String[] args) {
		Scanner sc = new Scanner(System.in);
		int a, b;
		System.out.println("Nhap a = ");
		a = sc.nextInt();
		System.out.println("Nhap b = ");
		b = sc.nextInt();
//		xuat ket qua
		System.out.println(a + " ==  " + b + " : " + (a==b));
		System.out.println(a + " !=  " + b + " : " + (a!=b));
		System.out.println(a + " >=  " + b + " : " + (a>=b));
		System.out.println(a + " <=  " + b + " : " + (a<=b));
		System.out.println(a + " >  " + b + " : " + (a>b));
		System.out.println(a + " <  " + b + " : " + (a<b));
		
		System.out.println("--------------------------------");
		System.out.println("ca hai so la so chan: "+(a%2 == 0 && b%2==0));
		System.out.println("ca hai so la so chan: "+(a%2 == 0 || b%2 == 0));
	}
}
