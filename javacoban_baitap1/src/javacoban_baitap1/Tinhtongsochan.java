package javacoban_baitap1;

import java.util.Scanner;

public class Tinhtongsochan {
	public static void main(String[] args) {
		Scanner sc = new Scanner(System.in);
		int n;
		System.out.println("Nhap n tu ban phim: ");
		n = sc.nextInt();
		// tinh tong cac so chan tu 2 -> n
		
		int sum = 0;
		for (int i = 2; i < n; i++) {
			if(n%2==0)
				sum+=i;
				System.out.println("Tong cac so chan la: " + sum);
		}
	}
}
