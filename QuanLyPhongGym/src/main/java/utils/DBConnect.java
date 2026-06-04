package utils;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnect {

    private static final String URL =
            "jdbc:sqlserver://localhost:1433;databaseName=QLPG2;encrypt=true;trustServerCertificate=true";

    private static final String USER = "sa";
    private static final String PASS = "123456";

    public static Connection getConnection() {
        try {
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            return DriverManager.getConnection(URL, USER, PASS);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    // THÊM ĐOẠN NÀY ĐỂ KIỂM TRA LỖI
    public static void main(String[] args) {
        Connection conn = getConnection();
        if (conn != null) {
            System.out.println("🎉 KẾT NỐI ĐẾN SQL SERVER THÀNH CÔNG RỒI!");
        } else {
            System.out.println("❌ KẾT NỐI THẤT BẠI. Hãy nhìn lên các dòng chữ đỏ ở Console phía dưới để xem lỗi gì.");
        }
    }
}