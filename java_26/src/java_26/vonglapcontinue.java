package java_26;

public class vonglapcontinue {
//	public static void main(String[] args) {
////		StringBuffer searchMe = new StringBuffer("peter piper picked");
////		int max = searchMe.length();
////		int numPs = 0;
////		System.out.println(searchMe);
//		int max = 100;
//		for (int i = 0; i < max; i++) {
////			//interested only in p's
////			if (searchMe.charAt(i) != 'p')
////				continue;
////			//process p's
////			numPs++;
////			searchMe.setCharAt(i, 'P');
//			if(i < 50)
//				continue;//k co label
////			continue bo qua cau lenh duoi continue quay nguoc len phia tren
//			System.out.println(i);
//		}
////		System.out.println("Found " + numPs + "p's in the string.");
////		System.out.println(searchMe);
//	}
	public static void main(String[] args) {

		outer: for (int i = 2; i <= 9; i++) {
			
			 for (int j = 1; j < 10; j++) {
				
				if(j>5)
					continue outer;
				System.out.println(i + " x " + j + " = " + i *j);
				
			}
			System.out.println("----------");
			
		}
}
}
