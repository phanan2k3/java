package java_17;

import java.util.Scanner;

public class vidu_timsole {
	public static void main(String[] args) {
		int n;
		Scanner sc = new Scanner(System.in);
		System.out.println("Nhap so nguyen n: ");
		n = sc.nextInt();
		
		// kiem traa tinh chan le
		if(n%2 ==0) {
			System.out.println("So " + n + " la so chan");
		}else {
			System.out.println("So " + n + " la so le");
		}
		
	}
	
}
