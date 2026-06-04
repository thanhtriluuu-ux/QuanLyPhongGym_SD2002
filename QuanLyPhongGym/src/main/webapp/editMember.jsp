<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="entity.Member" %>
<%@ page import="dao.MemberDAO" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cập Nhật Thông Tin Hội Viên</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; background-color: #f4f6f9; }
        .edit-box { background: white; padding: 25px; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); max-width: 500px; margin: 0 auto; }
        h3 { color: #1e3a8a; border-bottom: 2px solid #e2e8f0; padding-bottom: 8px; margin-top: 0; }
        label { display: block; margin-top: 12px; font-weight: bold; color: #334155; }
        input, select { width: 100%; padding: 8px; margin-top: 5px; box-sizing: border-box; border: 1px solid #cbd5e1; border-radius: 4px; }
        input[readonly] { background-color: #e2e8f0; cursor: not-allowed; }
        .btn-group { margin-top: 20px; display: flex; gap: 10px; }
        button { padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; font-weight: bold; }
        .btn-save { background: #2563eb; color: white; }
        .btn-cancel { background: #64748b; color: white; text-decoration: none; padding: 10px 20px; border-radius: 4px; font-size: 14px; text-align: center; }
        button:hover, .btn-cancel:hover { opacity: 0.9; }
    </style>
</head>
<body>

<%
    // Lấy mã hội viên từ thuộc tính ?id= trên thanh địa chỉ truyền sang
    String memberId = request.getParameter("id");
    Member m = null;
    if (memberId != null) {
        MemberDAO dao = new MemberDAO();
        m = dao.getMemberByID(memberId.trim());
    }
    
    if (m == null) {
        out.print("<script>alert('Không tìm thấy hội viên này!'); window.location='index.jsp';</script>");
        return;
    }
%>

    <div class="edit-box">
        <h3>Sửa Thông Tin Hội Viên</h3>
        
        <form action="member?action=update" method="POST">
            <label>Mã hội viên:</label>
            <input type="text" name="memberId" value="<%= m.getMemberID() %>" readonly>
            
            <label>Họ và tên:</label>
            <input type="text" name="fullName" value="<%= m.getFullName() %>" required>
            
            <label>Số điện thoại:</label>
            <input type="text" name="phone" value="<%= m.getPhone() != null ? m.getPhone() : "" %>">
            
            <label>Gói tập hiện tại:</label>
            <select name="package">
                <option value="Chưa đăng ký" <%= "Chưa đăng ký".equals(m.getGymPackage()) ? "selected" : "" %>>Chưa đăng ký</option>
                <option value="Gói tập 1 tháng" <%= "Gói tập 1 tháng".equals(m.getGymPackage()) ? "selected" : "" %>>Gói tập 1 tháng</option>
                <option value="Gói tập 3 tháng" <%= "Gói tập 3 tháng".equals(m.getGymPackage()) ? "selected" : "" %>>Gói tập 3 tháng</option>
                <option value="Gói tập 1 năm" <%= "Gói tập 1 năm".equals(m.getGymPackage()) ? "selected" : "" %>>Gói tập 1 năm</option>
            </select>
            
            <label>Trạng thái:</label>
            <select name="status">
                <option value="Đang hoạt động" <%= "Đang hoạt động".equals(m.getStatus()) ? "selected" : "" %>>Đang hoạt động</option>
                <option value="Khóa" <%= "Khóa".equals(m.getStatus()) ? "selected" : "" %>>Khóa</option>
            </select>
            
            <div class="btn-group">
                <button type="submit" class="btn-save">Lưu thay đổi</button>
                <a href="index.jsp" class="btn-cancel">Hủy bỏ</a>
            </div>
        </form>
    </div>

</body>
</html>