package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import dao.MemberDAO;
import entity.Member;

@WebServlet("/UpdateMemberServlet")
public class UpdateMemberServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        String memberID = request.getParameter("memberID");
        String fullName = request.getParameter("fullName");
        String phone = request.getParameter("phone");
        String gymPackage = request.getParameter("package");
        String status = request.getParameter("status");
        
        Member m = new Member();
        m.setMemberID(memberID);
        m.setFullName(fullName);
        m.setPhone(phone);
        m.setGymPackage(gymPackage);
        m.setStatus(status);
        
        MemberDAO dao = new MemberDAO();
        boolean success = dao.updateMember(m);
        
        if (success) {
            response.sendRedirect("index.jsp?status=update_success");
        } else {
            response.sendRedirect("index.jsp?status=update_fail");
        }
    }
}