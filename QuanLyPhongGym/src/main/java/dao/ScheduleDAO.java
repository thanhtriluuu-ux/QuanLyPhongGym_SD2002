package dao;

import java.sql.*;
import java.util.*;
import entity.Schedule;
import utils.DBConnect;

public class ScheduleDAO {

    /**
     * 1. Hàm lấy toàn bộ danh sách lịch tập từ SQL Server
     * Đổ dữ liệu ra bảng hiển thị trên giao diện index.jsp
     */
    public List<Schedule> getAllSchedules() {
        List<Schedule> list = new ArrayList<>();
        String sql = "SELECT ScheduleID, MemberID, TrainerID, ScheduleTime FROM Schedules ORDER BY ScheduleID DESC";

        try (Connection conn = DBConnect.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Schedule s = new Schedule();
                s.setScheduleID(rs.getInt("ScheduleID"));
                s.setMemberID(rs.getString("MemberID"));         
                s.setTrainerID(rs.getInt("TrainerID"));           
                s.setScheduleTime(rs.getString("ScheduleTime")); 
                list.add(s);
            }
        } catch (Exception e) {
            System.out.println("❌ Lỗi lấy danh sách lịch tập: " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }

    /**
     * 2. Hàm thêm mới lịch tập vào cơ sở dữ liệu
     * Trả về chuỗi kết quả rõ ràng để Servlet dễ dàng nhận biết và hiển thị alert bẫy lỗi phù hợp
     */
    public String addScheduleWithCheck(Schedule s) {
        // Kiểm tra xem mã hội viên (MemberID) có tồn tại trong hệ thống hay không trước khi xếp lịch
        String checkMemberSql = "SELECT COUNT(*) FROM Members WHERE MemberID = ?";
        // Kiểm tra xem mã huấn luyện viên (TrainerID) có tồn tại hay không
        String checkTrainerSql = "SELECT COUNT(*) FROM Trainers WHERE TrainerID = ?";
        
        String insertSql = "INSERT INTO Schedules(MemberID, TrainerID, ScheduleTime) VALUES(?, ?, ?)";

        try (Connection conn = DBConnect.getConnection()) {
            
            // Bước 2.1: Kiểm tra ngoại khóa MemberID
            try (PreparedStatement psCheckMem = conn.prepareStatement(checkMemberSql)) {
                psCheckMem.setString(1, s.getMemberID());
                try (ResultSet rs = psCheckMem.executeQuery()) {
                    if (rs.next() && rs.getInt(1) == 0) {
                        return "INVALID_MEMBER"; // Mã hội viên không tồn tại trong bảng Members
                    }
                }
            }

            // Bước 2.2: Kiểm tra ngoại khóa TrainerID
            try (PreparedStatement psCheckTrain = conn.prepareStatement(checkTrainerSql)) {
                psCheckTrain.setInt(1, s.getTrainerID());
                try (ResultSet rs = psCheckTrain.executeQuery()) {
                    if (rs.next() && rs.getInt(1) == 0) {
                        return "INVALID_TRAINER"; // Mã PT không tồn tại trong bảng Trainers
                    }
                }
            }

            // Bước 2.3: Thực hiện chèn dữ liệu sau khi mọi thứ đã hợp lệ
            try (PreparedStatement psInsert = conn.prepareStatement(insertSql)) {
                psInsert.setString(1, s.getMemberID());
                psInsert.setInt(2, s.getTrainerID());
                psInsert.setString(3, s.getScheduleTime());

                int rowAffected = psInsert.executeUpdate();
                if (rowAffected > 0) {
                    return "SUCCESS"; // Thêm lịch tập thành công rực rỡ
                }
            }
            
        } catch (Exception e) {
            System.out.println("❌ Lỗi trong quá trình thêm lịch tập: " + e.getMessage());
            e.printStackTrace();
        }
        return "FAILED"; // Lỗi hệ thống hoặc lỗi kết nối database
    }
 // 🌟 THÊM HÀM NÀY VÀO TRONG CLASS SCHEDULEDAO ĐỂ HẾT LỖI 500
 // 🌟 THÊM HÀM NÀY VÀO TRONG CLASS SCHEDULEDAO ĐỂ HẾT LỖI 500
    public boolean deleteSchedule(int scheduleID) throws Exception {
        // Câu lệnh SQL xóa lịch tập theo mã ID tự tăng (Đảm bảo tên bảng và khóa chính khớp với Database của bạn)
        String sql = "DELETE FROM Schedules WHERE ScheduleID = ?";
        
        try (java.sql.Connection conn = utils.DBConnect.getConnection();
             java.sql.PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, scheduleID);
            
            return ps.executeUpdate() > 0;
        }
    }
}