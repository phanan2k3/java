import java.net.ServerSocket;
import java.net.Socket; 
import java.util.Vector;

class ThreadedTimeHandler extends Thread {
	 Socket socket;
 public ThreadedTimeHandler(Socket s) {
		// TODO Auto-generated constructor stub
	 socket = s;
	}
 public void run() {
	 
 }
}
public class Main{
	static Vector v = new Vector();
	public static void main(String[] args) throws Exception{
		ServerSocket s = new ServerSocket(5555);
	 	
	 	while(true) {
	 		Socket socket = s.accept();
	 		ThreadedTimeHandler oi = new ThreadedTimeHandler(socket);
	 		oi.start();
	 		v.add(oi);
	 	}
	 }
}


