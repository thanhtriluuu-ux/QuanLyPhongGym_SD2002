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
    <title>Hệ Thống Quản Lý Phòng Gym - Thanh Toán</title>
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
        
        .search-wrapper { background: #f8fafc; border: 1px dashed #cbd5e1; border-radius: 8px; padding: 15px; }
    </style>
</head>
<body>

<header class="custom-header">
    <div class="header-container">
        <a href="index.jsp" class="header-logo">
            <i class="bi bi-lightning-charge-fill text-warning"></i> OLD TOWN <span>GYM</span></a>
        </a>
        <ul class="header-nav">
            <li><a href="index.jsp"><i class="bi bi-house-door"></i> Trang chủ</a></li>
            <li><a href="index2.jsp"><i class="bi bi-credit-card"></i> Thanh toán</a></li>
            <li><a href="index3.jsp"><i class="bi bi-calendar3"></i> Lịch tập</a></li>
        </ul>
        <div class="header-user">
            <i class="bi bi-person-circle me-1"></i> Quản trị viên
        </div>
    </div>
</header>

<div class="main-container">
    <h2 class="page-title">💰 Hệ Thống Quản Lý</h2>

    <div class="custom-card style-search">
        <form action="index.jsp" method="GET" class="row g-3 align-items-center">
            <div class="col-auto">
                <strong style="color: #1e40af; font-size: 16px;">🔍 Tìm kiếm nhanh hội viên (chuyển về trang chủ):</strong>
            </div>
            <div class="col-md-5">
                <input type="text" name="searchKeyword" class="form-control" placeholder="Nhập Số điện thoại hoặc Mã hội viên..." value="<%= request.getParameter("searchKeyword") != null ? request.getParameter("searchKeyword") : "" %>">
            </div>
            <div class="col-auto">
                <button type="submit" class="btn btn-primary">Tìm ngay</button>
                <% if(request.getParameter("searchKeyword") != null && !request.getParameter("searchKeyword").isEmpty()) { %>
                    <a href="index2.jsp" class="btn btn-link text-decoration-none text-secondary ms-2">[Xóa bộ lọc]</a>
                <% } %>
            </div>
        </form>
    </div>

    
    <div class="custom-card" id="khoi-thanh-toan">
        <h3>3. Chi tiết lịch sử thanh toán</h3>
        
        <form action="payment" method="POST" class="row g-2 mb-4 align-items-center search-wrapper">
            <input type="hidden" name="action" value="add">
            
            <div class="col-auto"><span class="fw-bold text-secondary">Thao tác nhanh:</span></div>
            <div class="col-md-3">
                <input type="text" id="payMemberID" name="memberID" class="form-control" placeholder="Mã hội viên (Ví dụ: HV001)" required>
            </div>
            <div class="col-md-3">
                <input type="number" name="amount" class="form-control" placeholder="Số tiền thanh toán (VNĐ)" required>
            </div>
            <div class="col-md-3">
                <button type="submit" class="btn btn-success">✔ Xác nhận thanh toán</button>
            </div>
        </form>
        
        <form action="index2.jsp" method="GET" class="row g-2 align-items-center mb-3" style="display: flex; justify-content: flex-end;">
            <input type="hidden" name="action" value="search">
            
            <div class="col-auto">
                <input type="text" name="memberID" class="form-control form-control-sm" placeholder="Mã HV" 
                       value="<%= request.getParameter("memberID") != null ? request.getParameter("memberID") : "" %>" style="width: 130px;">
            </div>
            
            <div class="col-auto">
                <select name="month" class="form-select form-select-sm" style="width: 100px;">
                    <option value="">Tháng</option>
                    <% String m = request.getParameter("month"); for(int i=1; i<=12; i++){ %>
                        <option value="<%=i%>" <%= (m != null && m.equals(String.valueOf(i))) ? "selected" : "" %>><%=i%></option>
                    <% } %>
                </select>
            </div>
            
            <div class="col-auto">
                <select name="year" class="form-select form-select-sm" style="width: 110px;">
                    <option value="">Năm</option>
                    <% String y = request.getParameter("year"); for(int yr=2024; yr<=2035; yr++){ %>
                        <option value="<%=yr%>" <%= (y != null && y.equals(String.valueOf(yr))) ? "selected" : "" %>><%=yr%></option>
                    <% } %>
                </select>
            </div>
            
            <div class="col-auto">
                <button type="submit" class="btn btn-sm btn-primary">🔍 Tìm kiếm</button>
                <a href="index2.jsp" class="btn btn-sm btn-secondary">Xóa bộ lọc</a>
            </div>
        </form>

        <table class="table-modern">
            <thead>
                <tr>
                    <th>Mã Giao Dịch</th>
                    <th>Mã Hội Viên</th>
                    <th>Số Tiền (VNĐ)</th>
                    <th>Ngày Giao Dịch</th>
                </tr>
            </thead>
            <tbody>
                <%
                    dao.PaymentDAO paymentDAO = new dao.PaymentDAO();
                    List<entity.Payment> paymentList = null;
                    
                    String action = request.getParameter("action");
                    if ("search".equals(action)) {
                        String sMemberID = request.getParameter("memberID");
                        String sMonth = request.getParameter("month");
                        String sYear = request.getParameter("year");
                        paymentList = paymentDAO.searchPayments(sMemberID, sMonth, sYear);
                    } else {
                        paymentList = paymentDAO.getAllPayments();
                    }

                    if(paymentList == null || paymentList.isEmpty()) {
                %>
                    <tr>
                        <td colspan="4" class="text-center text-muted py-4">Không tìm thấy kết quả nào.</td>
                    </tr>
                <%
                    } else {
                        java.text.DecimalFormat df = new java.text.DecimalFormat("#,###");
                        java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("dd/MM/yyyy HH:mm:ss");
                        for(entity.Payment p : paymentList) {
                %>
                    <tr>
                        <td class="fw-bold">#<%= p.getPaymentID() %></td>
                        <td class="text-primary fw-semibold"><%= p.getMemberID() %></td>
                        <td class="text-success fw-bold"><%= df.format(p.getAmount()) %> đ</td>
                        <td class="text-secondary"><%= sdf.format(p.getPaymentDate()) %></td>
                    </tr>
                <%
                        }
                    }
                %>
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

</body>
</html>