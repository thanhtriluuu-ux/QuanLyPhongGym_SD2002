package dao;

import java.sql.*;
import java.util.*;
import entity.Member;
import utils.DBConnect;

public class MemberDAO {

    // ========================================================
    // 1. CHỨC NĂNG TỰ ĐỘNG SINH MÃ HỘI VIÊN TIẾP THEO
    // ========================================================
    public String getNextMemberID() {
        String sql = "SELECT TOP 1 MemberID FROM Members ORDER BY MemberID DESC";
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            if (rs.next()) {
                String lastID = rs.getString("MemberID"); 
                int number = Integer.parseInt(lastID.substring(2)); 
                number++; 
                return String.format("HV%03d", number);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return "HV001"; 
    }

    // ========================================================
    // 2. CHỨC NĂNG KIỂM TRA TRÙNG SỐ ĐIỆN THOẠI
    // ========================================================
    public boolean isPhoneExists(String phone) {
        if (phone == null || phone.trim().isEmpty()) return false;
        
        String sql = "SELECT COUNT(*) FROM Members WHERE Phone = ?";
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, phone.trim());
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0; 
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // ========================================================
    // 3. CHỨC NĂNG THÊM MỚI (Tích hợp check trùng & tự sinh mã)
    // ========================================================
    public String addMemberWithCheck(Member m) {
        if (isPhoneExists(m.getPhone())) {
            return "DUPLICATE_PHONE";
        }

        String newID = getNextMemberID();
        m.setMemberID(newID);

        String sql = "INSERT INTO Members (MemberID, FullName, Phone, Package, Status) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, m.getMemberID());
            ps.setString(2, m.getFullName());
            ps.setString(3, m.getPhone());
            ps.setString(4, m.getGymPackage()); 
            ps.setString(5, m.getStatus());
            
            if (ps.executeUpdate() > 0) {
                return "SUCCESS";
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return "ERROR";
    }

    // ========================================================
    // 4. HÀM LẤY TOÀN BỘ DANH SÁCH HỘI VIÊN
    // ========================================================
    public List<Member> getAllMembers() {
        List<Member> list = new ArrayList<>();
        String sql = "SELECT MemberID, FullName, Phone, Package, Status FROM Members"; 
        
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) { 
            
            while (rs.next()) { 
                Member m = new Member(); 
                m.setMemberID(rs.getString("MemberID")); 
                m.setFullName(rs.getString("FullName")); 
                m.setPhone(rs.getString("Phone")); 
                m.setGymPackage(rs.getString("Package")); 
                m.setStatus(rs.getString("Status")); 
                list.add(m); 
            }
        } catch (Exception e) {
            e.printStackTrace(); 
        }
        return list; 
    }

    // ========================================================
    // 5. HÀM TÌM KIẾM HỘI VIÊN THEO MÃ HOẶC SĐT HOẶC TÊN (ĐÃ SỬA LỖI)
    // ========================================================
    public List<Member> searchMembers(String keyword) {
        List<Member> list = new ArrayList<>();
        // Chuẩn hóa câu lệnh SQL viết hoa đồng bộ tên cột dữ liệu
        String sql = "SELECT MemberID, FullName, Phone, Package, Status FROM Members "
                   + "WHERE MemberID LIKE ? OR Phone LIKE ? OR FullName LIKE ?";
        
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            String searchPattern = "%" + keyword.trim() + "%";
            ps.setString(1, searchPattern);
            ps.setString(2, searchPattern);
            ps.setString(3, searchPattern);
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Member m = new Member();
                    // SỬA LỖI TẠI ĐÂY: Thay các chuỗi tên cột cũ thành tên chuẩn trong SQL Server
                    m.setMemberID(rs.getString("MemberID")); 
                    m.setFullName(rs.getString("FullName"));
                    m.setPhone(rs.getString("Phone"));
                    m.setGymPackage(rs.getString("Package")); // Đổi từ gymPackage thành Package
                    m.setStatus(rs.getString("Status"));     // Đổi từ status thành Status
                    list.add(m);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // ========================================================
    // 6. HÀM ĐỔ DỮ LIỆU CŨ LÊN TRANG CHỈNH SỬA
    // ========================================================
    public Member getMemberByID(String id) {
        String sql = "SELECT MemberID, FullName, Phone, Package, Status FROM Members WHERE MemberID = ?"; 
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) { 
            
            ps.setString(1, id); 
            try (ResultSet rs = ps.executeQuery()) { 
                if (rs.next()) { 
                    Member m = new Member(); 
                    m.setMemberID(rs.getString("MemberID")); 
                    m.setFullName(rs.getString("FullName")); 
                    m.setPhone(rs.getString("Phone")); 
                    m.setGymPackage(rs.getString("Package")); 
                    m.setStatus(rs.getString("Status")); 
                    return m; 
                }
            }
        } catch (Exception e) {
            e.printStackTrace(); 
        }
        return null; 
    }

    // ========================================================
    // 7. HÀM LƯU DỮ LIỆU CẬP NHẬT (UPDATE)
    // ========================================================
    public boolean updateMember(Member m) {
        String sql = "UPDATE Members SET FullName = ?, Phone = ?, Package = ?, Status = ? WHERE MemberID = ?"; 
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) { 
            
            ps.setString(1, m.getFullName()); 
            ps.setString(2, m.getPhone()); 
            ps.setString(3, m.getGymPackage()); 
            ps.setString(4, m.getStatus()); 
            ps.setString(5, m.getMemberID()); 
            
            return ps.executeUpdate() > 0; 
        } catch (Exception e) {
            e.printStackTrace(); 
        }
        return false; 
    }

    // ========================================================
    // 8. HÀM XÓA AN TOÀN (TRANSACTION)
    // ========================================================
    public void deleteMember(String memberID) {
        String sqlPayments = "DELETE FROM Payments WHERE MemberID = ?";
        String sqlSchedules = "DELETE FROM Schedules WHERE MemberID = ?";
        String sqlMember = "DELETE FROM Members WHERE MemberID = ?";
        
        try (Connection conn = DBConnect.getConnection()) {
            conn.setAutoCommit(false); 
            
            try (PreparedStatement ps1 = conn.prepareStatement(sqlPayments)) {
                ps1.setString(1, memberID);
                ps1.executeUpdate();
            }
            
            try (PreparedStatement ps2 = conn.prepareStatement(sqlSchedules)) {
                ps2.setString(1, memberID);
                ps2.executeUpdate();
            }
            
            try (PreparedStatement ps3 = conn.prepareStatement(sqlMember)) {
                ps3.setString(1, memberID);
                ps3.executeUpdate();
            }
            
            conn.commit(); 
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}