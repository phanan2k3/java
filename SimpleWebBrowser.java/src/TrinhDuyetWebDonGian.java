import javax.swing.*;
import java.awt.*;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.io.IOException;
import javax.swing.event.HyperlinkEvent;
import javax.swing.event.HyperlinkListener;
import java.util.Stack;

public class TrinhDuyetWebDonGian {
    private static Stack<String> history = new Stack<>();

    public static void main(String[] args) {
        SwingUtilities.invokeLater(new Runnable() {
            public void run() {
                taoVaHienThiGiaoDien();
            }
        });
    }

    private static void taoVaHienThiGiaoDien() {
        JFrame frame = new JFrame("Trình Duyệt Web Đơn Giản");
        frame.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
        frame.setSize(800, 600);

        // Tạo một JEditorPane để hiển thị nội dung web
        final JEditorPane trinhDuyet = new JEditorPane();
        trinhDuyet.setEditable(false);
        JScrollPane scrollPane = new JScrollPane(trinhDuyet);

        // Tạo một JTextField để nhập URL
        final JTextField oNhapURL = new JTextField("https://www.google.com");
        loadURL(trinhDuyet, oNhapURL.getText());
        history.push(oNhapURL.getText());

        // Tạo nút điều hướng
        JButton nutGo = new JButton("Go");
        nutGo.addActionListener(new ActionListener() {
            public void actionPerformed(ActionEvent e) {
                String newURL = oNhapURL.getText().trim();
                loadURL(trinhDuyet, newURL);
                history.push(newURL); // Thêm URL hiện tại vào lịch sử
            }
        });

        // Tạo nút quay trở lại
        JButton nutBack = new JButton("Back");
        nutBack.addActionListener(new ActionListener() {
            public void actionPerformed(ActionEvent e) {
                if (!history.isEmpty()) {
                    String previousURL = history.pop();
                    loadURL(trinhDuyet, previousURL);
                    oNhapURL.setText(previousURL);
                }
            }
        });

        // Add HyperlinkListener cho đối tượng trinhDuyet
        trinhDuyet.addHyperlinkListener(new HyperlinkListener() {
            public void hyperlinkUpdate(HyperlinkEvent e) {
                if (e.getEventType() == HyperlinkEvent.EventType.ACTIVATED) {
                    String url = e.getURL().toString();
                    loadURL(trinhDuyet, url);
                    oNhapURL.setText(url);
                    history.push(url); // Thêm URL hiện tại vào lịch sử
                }
            }
        });

        // Tạo JPanel chứa các thành phần
        JPanel oTop = new JPanel();
        oTop.setLayout(new BorderLayout());
        oTop.add(oNhapURL, BorderLayout.CENTER);
        oTop.add(nutGo, BorderLayout.EAST);
        oTop.add(nutBack, BorderLayout.WEST);

        // Thêm oTop và scrollPane vào JFrame
        frame.add(oTop, BorderLayout.NORTH);
        frame.add(scrollPane, BorderLayout.CENTER);

        frame.setVisible(true);
    }

    private static void loadURL(JEditorPane trinhDuyet, String url) {
        try {
            trinhDuyet.setPage(url);
            //history.push(url);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }
}
