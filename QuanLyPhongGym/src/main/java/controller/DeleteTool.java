package controller;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import utils.DBConnect; // Đảm bảo package này đúng với dự án của bạn

public class DeleteTool {
    public static void main(String[] args) {
        String memberID = "HV001";
        Connection conn = null;
        
        // 1. Xóa lần lượt các bảng con (Payments, Schedules) trước khi xóa Members
        String sqlPayments = "DELETE FROM Payments WHERE MemberID = ?";
        String sqlSchedules = "DELETE FROM Schedules WHERE MemberID = ?";
        String sqlMember = "DELETE FROM Members WHERE MemberID = ?";
        
        try {
            conn = DBConnect.getConnection();
            conn.setAutoCommit(false); // Bắt đầu Transaction
            
            // Xóa Payments
            try (PreparedStatement ps1 = conn.prepareStatement(sqlPayments)) {
                ps1.setString(1, memberID);
                ps1.executeUpdate();
                System.out.println("Đã xóa dữ liệu bảng Payments...");
            }
            
            // Xóa Schedules
            try (PreparedStatement ps2 = conn.prepareStatement(sqlSchedules)) {
                ps2.setString(1, memberID);
                ps2.executeUpdate();
                System.out.println("Đã xóa dữ liệu bảng Schedules...");
            }
            
            // Xóa Members
            try (PreparedStatement ps3 = conn.prepareStatement(sqlMember)) {
                ps3.setString(1, memberID);
                ps3.executeUpdate();
                System.out.println("Đã xóa hội viên " + memberID + "...");
            }
            
            conn.commit(); // Lưu tất cả thay đổi
            System.out.println("✅ XÓA THÀNH CÔNG HV001!");
            
        } catch (Exception e) {
            System.err.println("❌ LỖI KHI XÓA: " + e.getMessage());
            try {
                if (conn != null) {
                    conn.rollback(); // Hoàn tác nếu có lỗi
                    System.out.println("Đã hoàn tác (rollback) để bảo vệ dữ liệu!");
                }
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
        } finally {
            // Đóng kết nối
            try { if (conn != null) conn.close(); } catch (SQLException ex) { ex.printStackTrace(); }
        }
    }
}