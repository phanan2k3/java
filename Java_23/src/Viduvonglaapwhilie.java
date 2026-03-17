import java.util.Scanner;

public class Viduvonglaapwhilie {
	public static void main(String[] args) {
		int x = 1;
		Scanner sc = new Scanner(System.in);
		while(x!=0) {
			System.out.println("Nhap x = 0 de thoat; nhap ky tu khac 0 de tiep tuc: " );
			x = sc.nextInt();
			}
		
		int i =0;
		while(true) {
			System.out.println(i);
			i++;
			if(i==10)
				break;
		}
	}
}
// không xác định trước cụ thể 
// thực hiện khi cái biểu thức đúng cho đến khi nó sai mới dừng lại
