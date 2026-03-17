package java_10;

public class vidu {
	public static void main(String[] args) {
		int a = 100;
		int b = 2;
		
		System.out.println("a = " + a);
		System.out.println("b = " + b);
//		ep kieu ngam dinh
		float c = a;
		float d = b;
		
		System.out.println("a = " + c);
		System.out.println("b = " + d);
//		ep kieu tuong minh
		float e = 3.5f;
		float f = 9.5f;
		
		int g = (int)e;
		int h = (int)f;
		 
		System.out.println("a = " + g);
		System.out.println("b = " + h);
		
//		ep kieu giua nguyn thuy va doi tuong
//		integer duoc viet san trong java tu doi tuong thanh kieu nguyen thuy
		int x = new Integer(32);
		System.out.println("x = " + x);
		
	}

}
