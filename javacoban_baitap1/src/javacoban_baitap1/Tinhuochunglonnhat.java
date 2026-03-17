package javacoban_baitap1;

import java.util.Scanner;

public class Tinhuochunglonnhat {
	//dinh nghia ham uoc chung lon nhat
	public static int Uocchung(int a, int b) {
		return (b==0)?a:Uocchung(b,a%b);
	}
	public static void main(String[] args) {
		int a;
		int b;
		Scanner sc = new Scanner(System.in);
		System.out.println("a= ");
		a = sc.nextInt();
		System.out.println("b =");
		b = sc.nextInt();
		System.out.println("Uocchunglonnhatcua a va b la: " + Uocchung(a, b));
	}
}
