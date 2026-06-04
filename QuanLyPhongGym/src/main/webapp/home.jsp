<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%
    request.setCharacterEncoding("UTF-8");
    response.setCharacterEncoding("UTF-8");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Old Town Gym - Fitness & Lifestyle Center</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;700;800&family=Roboto:wght@400;500&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --primary-color: #ff4d24; /* Màu cam đặc trưng của Gym thể thao */
            --dark-color: #111111;
            --light-dark: #1a1a1a;
            --text-muted: #e2e8f0;    /* ĐÃ SỬA: Tăng độ sáng từ #a0a0a0 lên trắng xám để text không bị chìm */
        }
        
        body {
            font-family: 'Roboto', sans-serif;
            background-color: #0b0b0b;
            color: #ffffff;
            overflow-x: hidden;
        }
        
        h1, h2, h3, .logo {
            font-family: 'Montserrat', sans-serif;
            font-weight: 700;
        }

        /* Navbar Custom */
        .navbar {
            background-color: rgba(17, 17, 17, 0.95);
            backdrop-filter: blur(10px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
        }
        .navbar-brand {
            font-weight: 800;
            letter-spacing: 1px;
            color: #ffffff !important;
        }
        .navbar-brand span {
            color: var(--primary-color);
        }
        .nav-link {
            color: #e0e0e0 !important;
            font-weight: 500;
            text-transform: uppercase;
            font-size: 0.9rem;
            letter-spacing: 0.5px;
            transition: color 0.3s;
        }
        .nav-link:hover {
            color: var(--primary-color) !important;
        }

        /* Hero Section */
        .hero-section {
            background: linear-gradient(rgba(0,0,0,0.65), rgba(11,11,11,1)), 
                        url('https://images.unsplash.com/photo-1517838277536-f5f99be501cd?q=80&w=1920') no-repeat center center/cover;
            height: 90vh;
            display: flex;
            align-items: center;
            padding-top: 80px;
        }
        .btn-custom {
            background-color: var(--primary-color);
            color: white;
            font-weight: 700;
            padding: 12px 30px;
            border-radius: 4px;
            border: none;
            text-transform: uppercase;
            letter-spacing: 1px;
            transition: all 0.3s ease;
        }
        .btn-custom:hover {
            background-color: #e03d16;
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255, 77, 36, 0.4);
        }

        /* Section Styling */
        .section-padding {
            padding: 80px 0;
        }
        .section-title {
            position: relative;
            margin-bottom: 15px;
            text-transform: uppercase;
            font-weight: 800;
            letter-spacing: 1px;
        }
        .section-title::after {
            content: '';
            display: block;
            width: 60px;
            height: 4px;
            background-color: var(--primary-color);
            margin: 15px auto 0;
        }
        .section-desc {
            color: #cbd5e1; /* ĐÃ SỬA: Sáng màu chữ giới thiệu phụ của Section */
            max-width: 600px;
            margin: 0 auto 40px;
        }

        /* Cards dịch vụ */
        .service-card {
            background-color: var(--light-dark);
            border: 1px solid rgba(255, 255, 255, 0.05);
            border-radius: 8px;
            overflow: hidden;
            transition: all 0.3s ease;
            height: 100%;
        }
        .service-card img {
            height: 220px;
            object-fit: cover;
            width: 100%;
            transition: transform 0.5s ease;
        }
        /* ĐÃ BỔ SUNG: Sửa triệt để chữ mô tả dịch vụ bị chìm đen ở hình 2 */
        .service-card p, .service-card .text-muted {
            color: #cbd5e1 !important; /* Đổi thành màu xám trắng rõ nét trên nền card tối */
            opacity: 1 !important;
            font-size: 0.9rem;
        }
        .service-card h3 {
            color: #ffffff !important; /* Đảm bảo tiêu đề card luôn trắng sáng */
        }
        .service-card:hover {
            transform: translateY(-10px);
            border-color: var(--primary-color);
            box-shadow: 0 10px 20px rgba(0,0,0,0.5);
        }
        .service-card:hover img {
            transform: scale(1.05);
        }

        /* Bảng giá */
        .price-card {
            background-color: var(--light-dark);
            border: 2px solid transparent;
            border-radius: 8px;
            padding: 40px 30px;
            text-align: center;
            transition: transform 0.3s;
            position: relative;
        }
        .price-card p {
            color: #e2e8f0; /* ĐÃ SỬA: Làm rõ chữ phụ của gói tập */
        }
        .price-card span {
            color: #94a3b8; /* ĐÃ SỬA: Làm rõ text tính năng đi kèm bên dưới */
        }
        .price-card.featured {
            border-color: var(--primary-color);
            background: linear-gradient(145deg, #222, #111);
        }
        .price-card .badge-featured {
            position: absolute;
            top: -15px;
            left: 50%;
            transform: translateX(-50%);
            background-color: var(--primary-color);
            color: white;
            padding: 5px 15px;
            font-size: 0.75rem;
            text-transform: uppercase;
            font-weight: bold;
            border-radius: 20px;
        }
        .price-card h2 {
            color: var(--primary-color);
            font-weight: 800;
            font-size: 2.5rem;
            margin: 20px 0;
        }

        /* Before After Box */
        .ba-box {
            position: relative;
            border-radius: 8px;
            overflow: hidden;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        .ba-badge {
            position: absolute;
            top: 15px;
            left: 15px;
            background-color: rgba(0, 0, 0, 0.7);
            color: white;
            padding: 4px 12px;
            font-size: 0.8rem;
            font-weight: bold;
            letter-spacing: 1px;
            border-radius: 4px;
        }
        .ba-badge.after {
            background-color: var(--primary-color);
        }

        /* Form Custom */
        .form-container-box {
            background-color: var(--light-dark);
            border-radius: 8px;
            padding: 40px;
            border: 1px solid rgba(255,255,255,0.05);
        }
        .form-control, .form-select {
            background-color: #252525;
            border: 1px solid #444;
            color: white !important;
            padding: 12px;
        }
        .form-control:focus, .form-select:focus {
            background-color: #2a2a2a;
            border-color: var(--primary-color);
            box-shadow: none;
        }
        /* ĐÃ SỬA: Nâng độ sáng chữ ẩn gợi ý (placeholder) trong ô Form */
        .form-control::placeholder {
            color: #94a3b8 !important; 
        }

        /* Footer */
        footer {
            background-color: var(--dark-color);
            border-top: 1px solid rgba(255, 255, 255, 0.05);
            padding: 60px 0 20px;
        }
        footer h5 {
            color: white;
            font-weight: 700;
            margin-bottom: 20px;
            text-transform: uppercase;
            font-size: 1rem;
            letter-spacing: 0.5px;
        }
        footer p, footer li, footer li a {
            color: #cbd5e1 !important; /* ĐÃ SỬA: Đẩy text thông tin liên hệ chân trang sáng rõ */
            font-size: 0.9rem;
            margin-bottom: 10px;
        }
        footer ul {
            list-style: none;
            padding: 0;
        }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg fixed-top navbar-dark py-3">
        <div class="container">
            <a class="navbar-brand" href="index.jsp">OLD TOWN <span>GYM</span></a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                <ul class="navbar-nav gap-2">
                    <li class="nav-item"><a class="nav-link text-white" href="index.jsp">Trang chủ</a></li>
                    <li class="nav-item"><a class="nav-link" href="#services">Dịch vụ</a></li>
                    <li class="nav-item"><a class="nav-link" href="#packages">Gói tập</a></li>
                    <li class="nav-item"><a class="nav-link" href="#bmi">Tính BMI</a></li>
                    <li class="nav-item"><a class="nav-link" href="#contact">Đăng ký</a></li>
                    <li class="nav-item ms-lg-3"><a class="btn btn-sm btn-outline-light px-3 py-2" href="index.jsp"><i class="bi bi-person-lock me-1"></i> Quản trị</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <section class="hero-section">
        <div class="container">
            <div class="row">
                <div class="col-lg-7">
                    <h1 class="display-3 text-white mb-2" style="font-weight: 800; letter-spacing: -1px;">OLD TOWN GYM</h1>
                    <h2 class="h3 mb-4" style="color: var(--primary-color); font-weight: 700;">Fitness & Lifestyle Center</h2>
                    <p class="lead text-secondary mb-5" style="max-width: 550px;">
                        Không gian tập luyện hiện đại, huấn luyện viên chuyên nghiệp và hệ thống quản lý hội viên thông minh hàng đầu.
                    </p>
                    <a href="#contact" class="btn btn-custom btn-lg shadow">Đăng ký tư vấn ngay</a>
                </div>
            </div>
        </div>
    </section>

    <section id="services" class="section-padding">
        <div class="container">
            <div class="text-center">
                <h2 class="section-title">Các dịch vụ của chúng tôi</h2>
                <p class="section-desc">Old Town Gym cung cấp nhiều dịch vụ tập luyện đa dạng phù hợp với từng mục tiêu cá nhân.</p>
            </div>
            
            <div class="row g-4 mt-2">
                <div class="col-md-6 col-lg-3">
                    <div class="service-card">
                        <img src="https://images.unsplash.com/photo-1571019613914-85f342c6a11e?q=80&w=600" alt="Personal Trainer" />
                        <div class="p-4">
                            <h3 class="h5 text-white mb-2">Personal Trainer</h3>
                            <p class="small text-muted mb-0">Huấn luyện viên cá nhân hỗ trợ xây dựng giáo án tập luyện riêng bám sát mục tiêu.</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-6 col-lg-3">
                    <div class="service-card">
                        <img src="https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?q=80&w=600" alt="Yoga" />
                        <div class="p-4">
                            <h3 class="h5 text-white mb-2">Yoga</h3>
                            <p class="small text-muted mb-0">Lớp học Yoga chuyên nghiệp giúp bạn cải thiện độ dẻo dai, phục hồi và thư giãn tinh thần.</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-6 col-lg-3">
                    <div class="service-card">
                        <img src="https://images.unsplash.com/photo-1534258936925-c58bed479fcb?q=80&w=600" alt="Group X" />
                        <div class="p-4">
                            <h3 class="h5 text-white mb-2">Group X</h3>
                            <p class="small text-muted mb-0">Các lớp tập nhóm nhảy sôi động theo nhạc sôi bừng, tạo nguồn động lực bứt phá tối đa.</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-6 col-lg-3">
                    <div class="service-card">
                        <img src="https://images.unsplash.com/photo-1534438327276-14e5300c3a48?q=80&w=600" alt="Gym" />
                        <div class="p-4">
                            <h3 class="h5 text-white mb-2">Gym</h3>
                            <p class="small text-muted mb-0">Hệ thống trang thiết bị nhập khẩu hiện đại, không gian tập rộng rãi tối ưu hiệu năng.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section id="packages" class="section-padding" style="background-color: #111111;">
        <div class="container">
            <div class="text-center">
                <h2 class="section-title">Gói tập ưu đãi</h2>
                <p class="section-desc">Lựa chọn các gói tập phù hợp linh hoạt nhất với thời gian và kinh tế của bạn.</p>
            </div>
            
            <div class="row g-4 mt-2 justify-content-center">
                <div class="col-md-4">
                    <div class="price-card">
                        <h3 class="h4 text-white">Basic</h3>
                        <p class="text-muted small">Gói tập tiêu chuẩn 1 tháng</p>
                        <h2>299.000đ</h2>
                        <hr class="border-secondary my-4">
                        <p class="small text-secondary mb-0"><i class="bi bi-check2-circle text-success me-2"></i>Tập luyện tại 1 chi nhánh cố định</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="price-card featured">
                        <span class="badge-featured">Phổ biến nhất</span>
                        <h3 class="h4 text-white">Premium</h3>
                        <p class="text-muted small">Gói tập toàn diện 3 tháng</p>
                        <h2>799.000đ</h2>
                        <hr class="border-secondary my-4">
                        <p class="small text-white mb-2"><i class="bi bi-check2-circle text-success me-2"></i>Tập không giới hạn khung giờ</p>
                        <p class="small text-white mb-0"><i class="bi bi-check2-circle text-success me-2"></i>Sử dụng full tủ đồ thông minh</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="price-card">
                        <h3 class="h4 text-white">VIP PT</h3>
                        <p class="text-muted small">Kèm cặp riêng huấn luyện viên</p>
                        <h2>1.500.000đ</h2>
                        <hr class="border-secondary my-4">
                        <p class="small text-secondary mb-0"><i class="bi bi-check2-circle text-success me-2"></i>Thiết kế giáo án dinh dưỡng & tập luyện riêng</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="section-padding bg-black">
        <div class="container">
            <div class="row align-items-center g-5">
                <div class="col-lg-5">
                    <h2 class="text-white mb-4" style="font-weight: 800;">BEFORE & AFTER</h2>
                    <p class="text-secondary mb-3">
                        Hội viên tại Old Town Gym được theo dõi sát sao quá trình chuyển đổi thể trạng thông qua các chỉ số Inbody cơ thể cụ thể.
                    </p>
                    <p class="text-secondary">
                        Hệ thống thông minh giúp lưu trữ lịch sử tiến độ luyện tập, hỗ trợ đắc lực giúp PT đánh giá và tinh chỉnh giáo án kịp thời cho từng học viên.
                    </p>
                </div>
                <div class="col-lg-7">
                    <div class="row g-3">
                        <div class="col-6">
                            <div class="ba-box">
                                <span class="ba-badge">BEFORE</span>
                                <img src="img/before.jpg" class="img-fluid w-100" style="min-height: 250px; object-fit: cover;" alt="Before" onError="this.src='https://images.unsplash.com/photo-1517838277536-f5f99be501cd?q=80&w=400'" />
                            </div>
                        </div>
                        <div class="col-6">
                            <div class="ba-box">
                                <span class="ba-badge after">AFTER</span>
                                <img src="img/after.jpg" class="img-fluid w-100" style="min-height: 250px; object-fit: cover;" alt="After" onError="this.src='https://images.unsplash.com/photo-1517838277536-f5f99be501cd?q=80&w=400'" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section id="bmi" class="section-padding" style="background-color: #111111;">
        <div class="container">
            <div class="row g-5 align-items-center">
                <div class="col-lg-6 d-none d-lg-block">
                    <img src="https://images.unsplash.com/photo-1594737625785-a6cbdabd333c?q=80&w=800" class="img-fluid rounded shadow" alt="BMI Banner" />
                </div>
                <div class="col-lg-6">
                    <div class="form-container-box">
                        <h2 class="text-white mb-2">TÍNH CHỈ SỐ BMI</h2>
                        <p class="text-muted mb-4 small">Kiểm tra ngay chỉ số cân nặng hiện tại để đưa ra lộ trình mục tiêu tối ưu.</p>
                        
                        <form id="bmiForm" class="row g-3">
                            <div class="col-12">
                                <input type="text" class="form-control" id="fullName" placeholder="Họ và tên" required />
                            </div>
                            <div class="col-md-6">
                                <input type="number" class="form-control" id="height" placeholder="Chiều cao (cm)" required />
                            </div>
                            <div class="col-md-6">
                                <input type="number" class="form-control" id="weight" placeholder="Cân nặng (kg)" required />
                            </div>
                            <div class="col-md-6">
                                <input type="number" class="form-control" id="age" placeholder="Tuổi" />
                            </div>
                            <div class="col-md-6">
                                <select class="form-select" id="gender">
                                    <option>Nam</option>
                                    <option>Nữ</option>
                                </select>
                            </div>
                            <div class="col-12 mt-4">
                                <button type="submit" class="btn btn-custom w-100">Tính Kết Quả Thể Trạng</button>
                            </div>
                        </form>
                        <h4 id="bmiResult" class="mt-4 text-warning fw-bold text-center"></h4>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section id="contact" class="section-padding bg-black">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-8">
                    <div class="form-container-box">
                        <div class="text-center mb-4">
                            <h2 class="text-white">ĐĂNG KÝ TƯ VẤN MIỄN PHÍ</h2>
                            <p class="text-muted small">Hãy gửi thông tin, đội ngũ huấn luyện viên sẽ liên hệ thiết kế lộ trình cho riêng bạn.</p>
                        </div>
                        
                        <form id="registerForm" class="row g-3">
                            <div class="col-md-6">
                                <input type="text" class="form-control" id="regName" placeholder="Họ và tên học viên" required />
                            </div>
                            <div class="col-md-6">
                                <input type="text" class="form-control" id="regPhone" placeholder="Số điện thoại liên hệ" required />
                            </div>
                            <div class="col-12">
                                <select class="form-select" id="regService">
                                    <option>Gói Basic - 1 tháng (299k)</option>
                                    <option>Gói Premium - 3 tháng (799k)</option>
                                    <option>Gói VIP PT - Huấn luyện viên cá nhân</option>
                                    <option>Lớp học Yoga thư giãn</option>
                                    <option>Lớp học Group X năng động</option>
                                </select>
                            </div>
                            <div class="col-12">
                                <textarea class="form-control" id="regMessage" rows="4" placeholder="Nội dung/mục tiêu mong muốn (Giảm cân, tăng cơ, cải thiện đau mỏi...)"></textarea>
                            </div>
                            <div class="col-12 text-center mt-4">
                                <button type="submit" class="btn btn-custom px-5">Gửi Đăng Ký Ngay</button>
                            </div>
                        </form>
                        <h4 id="registerResult" class="mt-3 text-success text-center"></h4>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <footer>
        <div class="container">
            <div class="row g-4">
                <div class="col-md-4">
                    <h5 class="text-white">OLD TOWN GYM</h5>
                    <p><i class="bi bi-telephone text-primary me-2"></i>Hotline: 1900 999 888</p>
                    <p><i class="bi bi-geo-alt text-primary me-2"></i>Địa chỉ: 52 Thành Thái, TP.HCM</p>
                    <p><i class="bi bi-clock text-primary me-2"></i>Mở cửa: 6:00 - 22:00</p>
                </div>
                <div class="col-md-2">
                    <h5>Dịch vụ</h5>
                    <ul>
                        <li>Gym Fitness</li>
                        <li>Yoga Thư Giãn</li>
                        <li>Group X Dance</li>
                        <li>Huấn Luyện Viên Cá Nhân</li>
                    </ul>
                </div>
                <div class="col-md-3">
                    <h5>Hệ thống Menu</h5>
                    <ul>
                        <li><a href="index.jsp" class="text-decoration-none text-muted">Trang chủ</a></li>
                        <li><a href="#services" class="text-decoration-none text-muted">Gói dịch vụ</a></li>
                        <li><a href="#bmi" class="text-decoration-none text-muted">Kiểm tra BMI</a></li>
                    </ul>
                </div>
                <div class="col-md-3">
                    <h5>Mạng Xã Hội</h5>
                    <div class="d-flex gap-3 fs-4 mt-2">
                        <a href="#" class="text-white"><i class="bi bi-facebook"></i></a>
                        <a href="#" class="text-white"><i class="bi bi-instagram"></i></a>
                        <a href="#" class="text-white"><i class="bi bi-tiktok"></i></a>
                        <a href="#" class="text-white"><i class="bi bi-youtube"></i></a>
                    </div>
                </div>
            </div>
            <hr class="border-secondary mt-5 mb-4">
            <div class="text-center text-muted small">
                Copyright © 2026 Old Town Gym. All Rights Reserved.
            </div>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script src="js/main.js"></script>
    
    <%
        String status = request.getParameter("status");
        if ("success".equals(status)) { %>
            <script>alert("✅ Gửi thông tin đăng ký tư vấn thành công!");</script>
        <% } else if ("fail".equals(status)) { %>
            <script>alert("❌ Gửi thông tin thất bại, vui lòng thử lại!");</script>
        <% }
    %>
</body>
</html>