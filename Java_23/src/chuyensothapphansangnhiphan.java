import java.util.Scanner;

public class chuyensothapphansangnhiphan {
	public static void main(String[] args) {
		int n;
		Scanner sc = new Scanner(System.in);
		System.out.println("Nhap so n tu ban phim: ");
		n = sc.nextInt();
		String nhiPhan = " ";
		/*
		 * chia lien tuc cho 2 va lay phan du
		 * dao nguoc chuoi lai => ket qua
		 * 10 : 2 = 5 du 0
		 * 5 : 2 = 2 du 1
		 * 2 :2 = 1 du 0
		 * 1 : 2 = 0 du 1
		 * dao nguoc -> 1010
		 * 0
		 * 10
		 * 010
		 * 1010
		 * */
		while(n > 0) {
			nhiPhan = (n%2) + nhiPhan;
			n = n/2;
		}
		System.out.println("He nhi phan la: " + nhiPhan);
	}
}
