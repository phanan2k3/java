import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.net.Socket;
import java.util.Scanner;
import java.io.IOException;

public class Client {
	public static void main(String[] args) {
		try {
			Socket socket  = new Socket("127.0.0.1", 6543);
	//      to cac luong gui va nhan du lieu
	//		luong gui
			DataOutputStream out = new DataOutputStream(socket.getOutputStream());
	//		luong nhan
			DataInputStream in = new DataInputStream(socket.getInputStream());
			
			float a,b;
			Scanner input = new Scanner(System.in);
			
			while(true) {
				System.out.println("Nhap a: ");
				a = input.nextFloat();
				System.out.println("Nhap b: ");
				b = input.nextFloat();
				
				String send = " " + a + " " + b;
				
				out.writeUTF(send);//chung ta moi day cai send len hang doi
				out.flush();
				
				//gui ket qua ra man hinh
					String received = in.readUTF();
					System.out.println("Tong: " + received);
					}
			
		} catch (Exception e) {
			System.out.println("Loi khong nhan duoc" + e);
		}

}
}