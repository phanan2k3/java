package java_17;

import java.util.Scanner;

public class giaiPhuongtrinhbachai {
	public static void main(String[] args) {
		
		double a,b,c,x1,x2,delta;
		
		Scanner sc = new Scanner(System.in);
		
		System.out.println("Nhap so a: ");
		a = sc.nextDouble();
		System.out.println("Nhap so b: ");
		b = sc.nextDouble();
		System.out.println("Nhap so c: ");
		c = sc.nextDouble();
//		phuong trinh bac hai: ax^2 + bx + c = 0
		/*
		 * voi a = 0
		 * voi a != 0
		 * bai 1 tim delta
		 * bai 2 kiem tra delta
		 * delta < 0 phuong trinh vo nghiem
		 * delta = 0 phuong trinh co nghiem kep x1=x2=-b/22a
		 * delta > 0 phuong trinh co hai nghiem phan biet
		 * x1 = (-b-sqrt(delta))/(2)a
		 * x2 = (-b+sqrt(delta))/(2)a*/
		if(a == 0) {
			System.out.println("Phuong trinh co mot nghiem: ");
			x1 = -c/b;
			System.out.println("x = " + x1);
		}else{
			
			delta = Math.pow(b, 2) - 4*a*c;
			
			if(delta > 0) {
				System.out.println("Phuong trinh co hai nghiem phan biet: ");
				x1 = (-b - Math.sqrt(delta))/(2*a);
				x2 = (-b + Math.sqrt(delta))/(2*a);
				System.out.println("x1 = " + x1);
				System.out.println("x2 = " + x2);
			}
			else if(delta == 0 ) {
				System.out.println("Phuong trinh co nhgiem kep: ");
				x1 = -b/(2*a);
				System.out.println("x1 = x2 = " + x1);
			}
			else{
				System.out.println("Phuong trinh vo nghiem");
			}
			
		}
		
	}
}
