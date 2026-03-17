package javacoban_baitap1;

import java.util.Scanner;

public class Kiemtra3canhtamgiac {
	public static void main(String[] args) {
		Scanner sc = new Scanner(System.in);
		double a,b,c;
		System.out.println("Nhap so a: ");
		a = sc.nextDouble();
		System.out.println("Nhap so b: ");
		b = sc.nextDouble();
		System.out.println("Nhap so c: ");
		c = sc.nextDouble();
		
		if((a+b>c) && (a+c>b )&& (b+c>a) &&(a>0)&&(b>0)&&(c>0)) {
			System.out.println("a,b,c la 3 canh cua: ");
				if((a==b) && (b==c)) {
					System.out.println("Tam giac deu");
				} else if ((a==b) || (b==c) || (c==a)) {
					System.out.println("Tam giac can");
				} else if(((a*a + b*b == c*c) && (a == b)) || ((a*a + c*c == b*b) && (a == c))|| ((c*c + b*b == a*a) && (c == b)) ) {
					System.out.println("Tam giac vuong can");
				} else if ((a*a + b*b == c*c) || (a*a + c*c == b*b) || (c*c + b*b == a*a) ) {
					System.out.println("Tam giac vuong");
				} else {
					System.out.println("Tam giac thuong");
				}
		} else {
			System.out.println("Nhap sai du lieu ban can phai nhap lai");
		}
		
	}
}