import java.io.*;
import java.net.*;
import java.util.Scanner;

public class chatRoomClient {
    public static void main(String[] args) {
        try {
            Socket socket = new Socket("localhost", 12345); // Kết nối đến server ở localhost và cổng 12345
            PrintWriter out = new PrintWriter(socket.getOutputStream(), true);
            BufferedReader in = new BufferedReader(new InputStreamReader(socket.getInputStream()));
            Scanner scanner = new Scanner(System.in);

            System.out.println("Connected to the chat server. Enter 'exit' to quit.");

            Thread inputThread = new Thread(() -> {
                try {
                    String message;
                    while ((message = in.readLine()) != null) {
                        System.out.println("Server: " + message);
                    }
                } catch (IOException e) {
                    e.printStackTrace();
                }
            });
            inputThread.start();

            String userMessage;
            while (true) {
                userMessage = scanner.nextLine();
                if ("exit".equalsIgnoreCase(userMessage)) {
                    break;
                }
                out.println(userMessage);
            }

            socket.close();
            scanner.close();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }
}
