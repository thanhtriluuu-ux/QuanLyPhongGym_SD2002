package servlet;

import java.io.IOException;
import dao.ScheduleDAO;
import entity.Schedule;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/schedule")
public class ScheduleServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // 🌟 Đảm bảo nhận dữ liệu tiếng Việt từ Form không bị lỗi font
        request.setCharacterEncoding("UTF-8");
        
        // 1. Đọc dữ liệu từ 3 ô input của Form xếp lịch tập
        String memberID = request.getParameter("memberID");
        String trainerIDStr = request.getParameter("trainerID");
        String timeSlot = request.getParameter("timeSlot"); 

        if (memberID != null && !memberID.trim().isEmpty() && trainerIDStr != null) {
            try {
                int trainerID = Integer.parseInt(trainerIDStr.trim());
                
                // 2. Đóng gói thông tin vào thực thể Schedule
                Schedule s = new Schedule();
                s.setMemberID(memberID.trim());
                s.setTrainerID(trainerID);
                s.setScheduleTime(timeSlot != null ? timeSlot.trim() : "");

                // 3. Gọi ScheduleDAO để thực hiện chèn dữ liệu
                ScheduleDAO dao = new ScheduleDAO();
                String result = dao.addScheduleWithCheck(s); 

                // 4. SỬA TẠI ĐÂY: Chuyển tất cả điểm đến sang index3.jsp để không bị bay về trang chủ khi THÊM lịch tập
                if ("SUCCESS".equals(result)) {
                    response.sendRedirect("index3.jsp?scheduleStatus=success");
                    return;
                } else if ("INVALID_MEMBER".equals(result)) {
                    response.sendRedirect("index3.jsp?scheduleStatus=invalid_member&wrongId=" + memberID);
                    return;
                } else if ("INVALID_TRAINER".equals(result)) {
                    response.sendRedirect("index3.jsp?scheduleStatus=invalid_trainer&wrongId=" + trainerID);
                    return;
                }
                
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }
        
        // Nếu xảy ra lỗi hệ thống hoặc dữ liệu trống, quay về báo thất bại (ở lại index3.jsp)
        response.sendRedirect("index3.jsp?scheduleStatus=fail");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("delete".equals(action)) {
            String idStr = request.getParameter("id");
            if (idStr != null) {
                try {
                    int id = Integer.parseInt(idStr);
                    ScheduleDAO dao = new ScheduleDAO();
                    dao.deleteSchedule(id); // Gọi hàm xóa dưới SQL
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
            // Đã chuẩn: Quay về trang lịch tập
            response.sendRedirect("index3.jsp");
            return;
        }
    }
}