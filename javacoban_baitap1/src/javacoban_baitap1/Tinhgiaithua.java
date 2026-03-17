package javacoban_baitap1;

public class Tinhgiaithua {
	//ham giai thua 
	public static long fact(int n) {
		//tinh giai thua
		int kq = 1;
		for(int i =2; i <= n;i++)
			kq *=i;
		return kq;
		//tinh gai thua
	}
	
	public static void main(String[] args) {
		//goi ham fact
		long S = fact(7) + fact(10) + fact(12) + fact(14);
		System.out.println("Sum =" + S);
	}
	
}
