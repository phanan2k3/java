package Server_Client;

import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.BufferedOutputStream;
import java.io.IOException;
import java.net.ServerSocket;
import java.net.Socket;
import java.util.Scanner;

import javax.swing.InputVerifier;
import javax.xml.crypto.Data;
public class Server {
	public static void main(String[] args) {
		try {
			//tao sẻver 1021
			ServerSocket server = new ServerSocket(6543);
			// server chap nhan du lieu tu cac cient cung port 1021
			Socket socket = server.accept();
			//tao luong gui tre ket qua client
			DataOutputStream out = new DataOutputStream(socket.getOutputStream());
			//tao luong nhan du lieu tra tu client toi
			DataInputStream in = new DataInputStream(socket.getInputStream());
			
			Scanner input = new Scanner(System.in);
			
			while(true) {
				//doc du lieu tu client gui ve
				String str = in.readUTF();
				/* khi ta nhap vaoq , he thong se thoat equalsingogracase la ham so sach chuoi kieu string ma khong quan taa
				 * taam la chu hoa hya chu thuog. neu l nhap vao q hoawjc Q thif ham tra ve la true va thoat khoi vong lap while*/
				if(str.equalsIgnoreCase("q")) {
					break;
				}else {
					System.out.println("Client: " + str);
					
				}
//				gui du lieu cho client
				System.out.println("\n I: ");
				out.writeUTF(input.nextLine());//them du lieu muon gui vao hang cho
				out.flush();//day du lieu sang ben client
			}
//			dong luong
			in.close();
			out.close();
			socket.close();
			server.close();
		} catch (IOException e) {
			System.out.println("Loi gui nhan");
		}
	}
}
