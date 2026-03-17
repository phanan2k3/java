package java_17;

import java.util.Scanner;

public class Giaipt_bacnhat {
	//PTB1 AX+B=0
	/*
	 * NEU A = 0
	 * 		NEU B =0 => PT CO VO SO NGHIEM
	 * 		NEU B != 0 => PT VO NGHIEM
	 * NEU A != 0 
	 * 		co nghiem x = -b/a*/
	public static void main(String[] args) {
		double a,b,x;
		Scanner sc = new Scanner(System.in);
		System.out.println("Nhap so a: ");
		a  = sc.nextDouble();
		System.out.println("Nhap so b: ");
		b = sc.nextDouble();
		
		//neu a = 0
		if (a==0) {
			//tinh huong a==0 va b ==0
			if(b==0) {
				System.out.println("Phuong trinh vo so nghiem");
			}else {
				//tinh huong a==0 va b !=0
				System.out.println("Phuong trinh vo nghiem");
			}
		}else {
			//tinh huong a!=0
			x = -b/a;
			System.out.println("Co nghiem x = " + x);
		}
	}
}
