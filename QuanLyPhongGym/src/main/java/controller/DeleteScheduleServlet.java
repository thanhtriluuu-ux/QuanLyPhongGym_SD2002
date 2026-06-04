package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import dao.ScheduleDAO;

// 🌟 Đảm bảo viết đúng chữ thường để khớp với href="deleteSchedule?id=..." trên index.jsp
@WebServlet("/deleteSchedule")
public class DeleteScheduleServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        
        if (idParam != null && !idParam.trim().isEmpty()) {
            try {
                // Ép kiểu từ String sang int vì ID lịch tập thường là số tự tăng
                int scheduleID = Integer.parseInt(idParam.trim());
                
                ScheduleDAO dao = new ScheduleDAO();
                boolean success = dao.deleteSchedule(scheduleID);
                
                if (success) {
                    response.sendRedirect("index.jsp?status=delete_schedule_success");
                } else {
                    response.sendRedirect("index.jsp?status=delete_schedule_fail");
                }
                return;
            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("index.jsp?status=delete_schedule_fail");
                return;
            }
        }
        response.sendRedirect("index.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}