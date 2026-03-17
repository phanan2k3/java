import java.io.*;
import java.net.*;

public class TCPServer {
    public static void main(String[] args) {
        int portNumber = 12345;

        try {
            ServerSocket serverSocket = new ServerSocket(portNumber);
            System.out.println("Server is listening on port " + portNumber);

            while (true) {
                Socket clientSocket = serverSocket.accept();
                System.out.println("Connected to client: " + clientSocket.getInetAddress());

                // Luồng nhận dữ liệu từ client
                BufferedReader in = new BufferedReader(new InputStreamReader(clientSocket.getInputStream()));
                // Luồng gửi kết quả về client
                PrintWriter out = new PrintWriter(clientSocket.getOutputStream(), true);

                // Đọc dữ liệu từ client
                String input = in.readLine();
                String[] tokens = input.split(" "); // Tách số và toán tử

                float a = Float.parseFloat(tokens[0]);
                float b = Float.parseFloat(tokens[1]);
                String operator = tokens[2];

                float result = calculate(a, b, operator);

                // Gửi kết quả về client
                out.println("Ket qua: " + result);

                // Đóng luồng và socket của client
                in.close();
                out.close();
                clientSocket.close();
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public static float calculate(float a, float b, String operator) {
        switch (operator) {
            case "+":
                return a + b;
            case "-":
                return a - b;
            case "*":
                return a * b;
            case "/":
                return a / b;
            default:
                throw new IllegalArgumentException("Khong ho tro phep toan: " + operator);
        }
    }
}
