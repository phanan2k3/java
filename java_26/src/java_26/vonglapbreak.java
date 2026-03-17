package java_26;

public class vonglapbreak {
//	public static void main(String[] args) {
//		int out, in =0;
//		for(out = 0; out < 10; out++) {
//			for (in = 0; in < 20; in++) {
//				if(in> 10)
//					break;
//				
//			}
//			System.out.println("Ben trong vong lap lon: out = "+ out+ ", in = " + in);
//		}
//		System.out.println("Ben ngoai vong lap lon: out = "+ out+ ", in = " + in);
//	}
	public static void main(String[] args) {
		int out, in =0;
		outer: for(out = 0; out < 10; out++) {
			for (in = 0; in < 20; in++) {
				if(in> 10)
					break outer;
				
			}
			//neu co outer no se chi den choco chu outer lun va thuc hien con cau lenh ben trong break lun vong lap ben ngoai
			//se dung lai neu ta dat outer
			//co nghia la thuc hien lenh ben ngoai lenh ben trong khong thuc hien duoc
			System.out.println("Ben trong vong lap lon: out = "+ out+ ", in = " + in);
		}
		System.out.println("Ben ngoai vong lap lon: out = "+ out+ ", in = " + in);
	} 
}
 