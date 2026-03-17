import java.io.*;
import java.net.*;
import java.util.Scanner;

public class TCPClient {
    public static void main(String[] args) {
        String serverAddress = "127.0.0.1";
        int serverPort = 12345;

        try {
            Socket socket = new Socket(serverAddress, serverPort);

            // Luồng gửi dữ liệu đến server
            PrintWriter out = new PrintWriter(socket.getOutputStream(), true);
            // Luồng nhận kết quả từ server
            BufferedReader in = new BufferedReader(new InputStreamReader(socket.getInputStream()));

            Scanner scanner = new Scanner(System.in);

            while (true) {
                System.out.println("Nhap so a: ");
                float a = scanner.nextFloat();
                System.out.println("Nhap so b: ");
                float b = scanner.nextFloat();
                System.out.println("Nhap toan tu (+, -, *, /): ");
                String operator = scanner.next();

                // Gửi dữ liệu đến server
                String sendData = a + " " + b + " " + operator;
                out.println(sendData);

                // Nhận và hiển thị kết quả từ server
                String received = in.readLine();
                System.out.println("Ket qua tu server: " + received);
                
            }
           
            // Đóng luồng và socket
         
        } catch (IOException e) {
            e.printStackTrace();
        }
    }
}
