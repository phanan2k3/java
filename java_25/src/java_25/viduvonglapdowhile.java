package java_25;

import java.util.Scanner;

public class viduvonglapdowhile {
	public static void main(String[] args) {
		 int n ;
		 Scanner sc = new Scanner(System.in);
		
		 do {
			 System.out.println("Nhap n > 0: ");
			 n = sc.nextInt();
		 }while(n<=0);
	}
}
