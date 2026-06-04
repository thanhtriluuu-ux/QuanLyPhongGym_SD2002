<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="entity.*" %>
<%@ page import="java.net.URLDecoder" %>
<%@ page import="dao.ScheduleDAO, entity.Schedule, java.util.List" %>
<%
    // Ép mã hóa UTF-8 để không lỗi font khi xử lý tìm kiếm
    request.setCharacterEncoding("UTF-8");
    response.setCharacterEncoding("UTF-8");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hệ Thống Quản Lý Phòng Gym</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    
    <style>
        body { 
            background-color: #f1f5f9; 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
            color: #334155;
            padding-top: 75px; /* Tạo khoảng trống để không bị Header che mất nội dung */
        }
        
        /* ==================== ĐỊNH DẠNG HEADER ==================== */
        .custom-header {
            background-color: #1e3a8a; /* Màu xanh đậm đồng bộ với màu tiêu đề */
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            z-index: 1030;
            padding: 12px 0;
            transition: all 0.3s ease;
        }
        .header-container {
            max-width: 1300px;
            margin: 0 auto;
            padding: 0 15px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        .header-logo {
            color: white;
            font-size: 1.4rem;
            font-weight: 800;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .header-logo:hover { color: #93c5fd; }
        .header-nav {
            display: flex;
            gap: 20px;
            margin: 0;
            padding: 0;
            list-style: none;
        }
        .header-nav a {
            color: #e2e8f0;
            text-decoration: none;
            font-weight: 600;
            font-size: 0.95rem;
            padding: 8px 14px;
            border-radius: 6px;
            transition: all 0.2s ease;
            display: flex;
            align-items: center;
            gap: 6px;
        }
        .header-nav a:hover {
            color: white;
            background-color: rgba(255, 255, 255, 0.15);
        }
        .header-user {
            color: white;
            font-weight: 600;
            background: rgba(255, 255, 255, 0.1);
            padding: 8px 16px;
            border-radius: 50px;
            font-size: 0.9rem;
            border: 1px solid rgba(255, 255, 255, 0.2);
        }
        /* ======================================================== */

        .main-container { max-width: 1300px; margin: 30px auto; padding: 0 15px; }
        .page-title { color: #1e3a8a; font-weight: 800; margin-bottom: 25px; }
        
        .custom-card { 
            background: white; 
            padding: 25px; 
            border-radius: 12px; 
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05), 0 2px 4px -1px rgba(0, 0, 0, 0.03);
            border: 1px solid #e2e8f0; 
            margin-bottom: 25px;
            scroll-margin-top: 90px; /* Thêm khoảng đệm khi cuộn menu đỡ bị lấp */
        }
        .custom-card h3 { 
            color: #1e293b; 
            font-size: 1.25rem; 
            font-weight: 700; 
            border-left: 4px solid #3b82f6; 
            padding-left: 10px; 
            margin-bottom: 20px;
            margin-top: 0;
        }
        
        .table-modern { width: 100%; border-collapse: separate; border-spacing: 0; margin-top: 10px; }
        .table-modern th { background-color: #f8fafc; padding: 14px 16px; border-bottom: 2px solid #e2e8f0; color: #475569; font-weight: 600; }
        .table-modern td { padding: 14px 16px; border-bottom: 1px solid #f1f5f9; vertical-align: middle; }
        .table-modern tr:hover { background-color: #f8fafc; }
        
        .form-control, .form-select { border-color: #cbd5e1; padding: 10px 14px; }
        .form-control:focus, .form-select:focus { border-color: #3b82f6; box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.15); }
        .btn { padding: 10px 20px; font-weight: 600; border-radius: 6px; transition: all 0.2s ease; }
        .btn:hover { transform: translateY(-1px); }
        
        .badge-active { background-color: #dcfce7; color: #15803d; padding: 6px 12px; border-radius: 50px; font-size: 12px; font-weight: 600; }
        .badge-locked { background-color: #fee2e2; color: #b91c1c; padding: 6px 12px; border-radius: 50px; font-size: 12px; font-weight: 600; }
        
        .search-wrapper { background: #f8fafc; border: 1px dashed #cbd5e1; border-radius: 8px; padding: 15px; }
    </style>
</head>
<body>

<header class="custom-header">
    <div class="header-container">
        <a href="home.jsp" class="header-logo">
            <i class="bi bi-lightning-charge-fill text-warning"></i> OLD TOWN <span>GYM</span></a>
        </a>
        <ul class="header-nav">
            <li><a href="home.jsp"><i class="bi bi-house-door"></i> Trang chủ</a></li>
            <li><a href="index2.jsp"><i class="bi bi-credit-card"></i> Thanh toán</a></li>
            <li><a href="index3.jsp"><i class="bi bi-calendar3"></i> Lịch tập</a></li>
        </ul>
        <div class="header-user">
            <i class="bi bi-person-circle me-1"></i> Quản trị viên
        </div>
    </div>
</header>

<div class="main-container">
    <h2 class="page-title">🏋️ Hệ Thống Quản Lý</h2>

    <div class="custom-card style-search">
        <form action="index.jsp" method="GET" class="row g-3 align-items-center">
            <div class="col-auto">
                <strong style="color: #1e40af; font-size: 16px;">🔍 Tìm kiếm hội viên:</strong>
            </div>
            <div class="col-md-5">
                <input type="text" name="searchKeyword" class="form-control" placeholder="Nhập Số điện thoại hoặc Mã hội viên..." value="<%= request.getParameter("searchKeyword") != null ? request.getParameter("searchKeyword") : "" %>">
            </div>
            <div class="col-auto">
                <button type="submit" class="btn btn-primary">Tìm ngay</button>
                <% if(request.getParameter("searchKeyword") != null && !request.getParameter("searchKeyword").isEmpty()) { %>
                    <a href="index.jsp" class="btn btn-link text-decoration-none text-secondary ms-2">[Xóa bộ lọc]</a>
                <% } %>
            </div>
        </form>
    </div>

    <div class="custom-card" id="khoi-hoi-vien">
        <h3>2. Quản lý hội viên (CRUD)</h3>
        
        <form action="member?action=add" method="POST" class="row g-2 mb-4 align-items-center">
            <div class="col-md-3">
                <input type="text" name="fullName" class="form-control" placeholder="Họ tên hội viên" required>
            </div>
            <div class="col-md-2">
                <input type="text" name="phone" class="form-control" placeholder="Số điện thoại">
            </div>
            <div class="col-md-3">
                <select name="package" class="form-select">
                    <option value="Chưa đăng ký">-- Chọn gói tập đăng ký --</option>
                    <option value="Gói tập 1 tháng">Gói tập Basic</option>
                    <option value="Gói tập 3 tháng">Gói tập Premium</option>
                    <option value="Gói tập 1 năm">Gói tập VIP PT</option>
                </select>
            </div>
            <div class="col-md-2">
                <select name="status" class="form-select">
                    <option value="Đang hoạt động">Đang hoạt động</option>
                    <option value="Khóa">Khóa</option>
                </select>
            </div>
            <div class="col-md-2">
                <button type="submit" class="btn btn-success w-100">＋ Thêm hội viên</button>
            </div>
        </form>

        <table class="table-modern">
            <thead>
                <tr>
                    <th>Mã HV</th>
                    <th>Họ tên</th>
                    <th>Số điện thoại</th>
                    <th>Gói tập</th>
                    <th>Trạng thái</th>
                    <th class="text-center">Hành động</th>
                </tr>
            </thead>
            <tbody>
                <%
                    dao.MemberDAO memberDAO = new dao.MemberDAO();
                    String keyword = request.getParameter("searchKeyword");
                    List<entity.Member> listMembers;
                    
                    if (keyword != null && !keyword.trim().isEmpty()) {
                        listMembers = memberDAO.searchMembers(keyword.trim());
                    } else {
                        listMembers = memberDAO.getAllMembers();
                    }
                    
                    if (listMembers != null && !listMembers.isEmpty()) {
                        for (entity.Member m : listMembers) {
                %>
                <tr>
                    <td class="fw-bold text-dark"><%= m.getMemberID() %></td>
                    <td><%= m.getFullName() %></td>
                    <td><%= m.getPhone() != null ? m.getPhone() : "<span class='text-muted'>Chưa có</span>" %></td>
                    <td><span class="badge bg-light text-dark border"><%= m.getGymPackage() != null ? m.getGymPackage() : "Chưa đăng ký" %></span></td>
                    <td>
                        <% if("Đang hoạt động".equals(m.getStatus())) { %>
                            <span class="badge badge-active">Đang hoạt động</span>
                        <% } else { %>
                            <span class="badge badge-locked">Khóa</span>
                        <% } %>
                    </td>
                    <td class="text-center">
                        <a href="editMember.jsp?id=<%= m.getMemberID() %>" class="btn btn-sm btn-outline-primary me-1">Sửa</a>
                        <a href="member?action=delete&id=<%= m.getMemberID() %>" class="btn btn-sm btn-outline-danger me-2" onclick="return confirm('Bạn có chắc chắn muốn xóa hội viên này không?')">Xóa</a>
                        <a href="javascript:void(0);" onclick="quickPay('<%= m.getMemberID() %>')" class="btn btn-sm btn-success text-white">💰 Thanh toán</a>
                    </td>
                </tr>
                <% 
                        }
                    } else {
                %>
                <tr>
                    <td colspan="6" class="text-center text-muted py-4">Không tìm thấy thông tin hội viên nào.</td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
   
</div>

<%
String status = request.getParameter("status");
String payStatus = request.getParameter("payStatus");

if ("add_success".equals(status)) { %>
    <script>alert("✅ Thêm hội viên mới thành công!");</script>
<% } else if ("add_fail".equals(status) || "fail".equals(payStatus)) { %>
    <script>alert("❌ Thao tác thất bại! Vui lòng kiểm tra lại dữ liệu.");</script>
<% } else if ("update_success".equals(status)) { %>
    <script>alert("✅ Cập nhật thông tin hội viên thành công!");</script>
<% } else if ("delete_success".equals(status)) { %>
    <script>alert("✅ Đã xóa hội viên khỏi hệ thống thành công!");</script>
<% } else if ("success".equals(payStatus)) { %>
    <script>alert("✅ Ghi nhận giao dịch thanh toán thành công!");</script>
<% } else if ("invalid_member".equals(payStatus)) { %>
    <script>alert("⚠ Không tìm thấy Mã Hội Viên này trong hệ thống!");</script>
<% } %>

<script>
function quickPay(memberID) {
    var inputTarget = document.getElementById("payMemberID");
    if(inputTarget) {
        inputTarget.value = memberID; 
        inputTarget.scrollIntoView({ behavior: 'smooth', block: 'center' }); 
        inputTarget.focus(); 
    }
}
</script>
</body>
</html>