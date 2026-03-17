import java.net.ServerSocket;
import java.net.Socket;
import java.io.IOException;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOError;


public class Server {
	public static void main(String[] args) {
		try {
			ServerSocket x = new ServerSocket(6543);
			
			Socket socket  = x.accept();//de cho phep ket noi voi cac client khac
			//to cac luong gui va nhan du lieu
//			luong gui 
			DataOutputStream out = new DataOutputStream(socket.getOutputStream());
			
//			luong nhan
			DataInputStream in = new DataInputStream(socket.getInputStream());
			
			
			while(true) {
				
				String received = in.readUTF();
				
				String arr[] = received.split(" ");
				
				float tong = Float.parseFloat(arr[0]) + Float.parseFloat(arr[1]);
				
				out.writeUTF("" + tong);//khong day truc tiep sang client day len hang doi
				
				out.flush();// no day di
			}
		} catch (Exception e) {
			System.out.println(e);
		}
	}
}
