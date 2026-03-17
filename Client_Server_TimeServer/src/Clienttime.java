import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.net.Socket;
public class Clienttime {
	public static void main(String[] args) throws Exception {
		Socket socket = new Socket("localhost",7000);
		DataInputStream din = new DataInputStream(socket.getInputStream());
		String time = din.readUTF();
		System.out.println(time);
	}
}
