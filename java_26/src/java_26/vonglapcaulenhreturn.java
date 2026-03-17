 package java_26;

public class vonglapcaulenhreturn {
	public static void main(String[] args) {

		for (int i = 2; i <= 9; i++) {
			
			 for (int j = 1; j < 10; j++) {
				
				if(j>5)
					return;
				//ket thuc lun cai ham nay, ngung lun cai ham nay lun, ngung luon chuong trinh, ham main
				System.out.println(i + " x " + j + " = " + i *j);
				
			}
			System.out.println("----------");
			
		}

}
}
