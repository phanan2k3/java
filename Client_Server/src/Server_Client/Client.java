package Server_Client;

import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.BufferedOutputStream;
import java.io.IOException;
import java.net.ServerSocket;
import java.net.Socket;
import java.util.Scanner;

public class Client {
	public static void main(String[] args) {
		try {
			//khai bao ip va port
			Socket socket  = new Socket("127.0.0.1",1);
			//tao luong gui tre ket qua server
			DataOutputStream out = new DataOutputStream(socket.getOutputStream());
			//tao luong nhan du lieu toi server
			DataInputStream in = new DataInputStream(socket.getInputStream());
			
			Scanner input = new Scanner(System.in);
			
			while(true) {
				//gui du lieu leen server
				System.out.println("\n I: ");
				out.writeUTF(input.nextLine());
				out.flush();
//			doc du lieu tu server gui ve
				String str = in.readUTF();
				/*neu ket qua nhan ve la 1 chu q thi se thoat
				 * neu khong nhan duoc thi in ra ket qua nhan duoc tu server*/
				if(str.equalsIgnoreCase("q")) {
					break;
				}else {
					System.out.println("Server: "+ str);
				}
			}
//			dong luong
			in.close();
			out.close();
			socket.close();
		} catch (IOException e) {
			System.out.println("Loi gui nhan");
		}
	}

}
