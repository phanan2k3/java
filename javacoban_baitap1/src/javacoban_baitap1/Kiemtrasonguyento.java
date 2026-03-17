package javacoban_baitap1;

import java.util.Scanner;

public class Kiemtrasonguyento {
	public static void main(String[] args) {
		int N;
		int i;
		Scanner sc = new Scanner(System.in);
		System.out.println("Nhap du lieu N tu ban phim: ");
		N = sc.nextInt();
		
		//kiem tra so nguyen to
		for ( i = 2; i <= Math.round(Math.sqrt(N)); i++) 
			if(N%i==0)//N chia het cho i thi khong phai so nguyen to
				break;
			if(i <= Math.round(Math.sqrt(N)))
				System.out.println("N khong phai la so nguyen to: ");
			else
				System.out.println("N la so nguyen to");
	}
}
