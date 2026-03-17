package javacoban_baitap1;

public class Sapxepmang {
	public static void main(String[] args) {
		//tao gia tri cho mang
		int[] A= {1,2,3,4,5};
		
		//SAP xep mang theo thu tu tang dan
		for (int i = 0; i < A.length-1; i++) {
			for (int j = i + 1; j < A.length; j++) {
				if(A[i] > A[j]) {
					int t = A[i];
					A[i] = A[j];
					A[j] =t;
					
				}
			}
		}
		for (int i = 0; i < A.length; i++) {
			System.out.println(A[i] + " ");
		}
	}
}
