package servlet;

import java.io.IOException;

import dao.MemberDAO;
import entity.Member;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/member")
public class MemberServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // ================= GET =================
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        String id = request.getParameter("id");

        if ("delete".equals(action) && id != null) {
            try {
                MemberDAO dao = new MemberDAO();
                dao.deleteMember(id.trim());

                response.sendRedirect("index.jsp?status=delete_success");

            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("index.jsp?status=delete_fail");
            }

        } else {
            response.sendRedirect("index.jsp");
        }
    }

    // ================= POST =================
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            handleAdd(request, response);

        } else if ("update".equals(action)) {
            handleUpdate(request, response);

        } else {
            response.sendRedirect("index.jsp");
        }
    }

    // ================= ADD =================
    private void handleAdd(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        try {

            String fullName = request.getParameter("fullName");
            String phone = request.getParameter("phone");
            String gymPackage = request.getParameter("package");
            String status = request.getParameter("status");

            if (fullName == null || fullName.trim().isEmpty()) {
                response.sendRedirect("index.jsp?status=invalid_name");
                return;
            }

            Member m = new Member();
            m.setFullName(fullName.trim());
            m.setPhone(phone != null ? phone.trim() : "");
            m.setGymPackage(gymPackage);
            m.setStatus(status);

            MemberDAO dao = new MemberDAO();

            String result = dao.addMemberWithCheck(m);

            if ("SUCCESS".equalsIgnoreCase(result)
                    || "OK".equalsIgnoreCase(result)
                    || result == null) {

                response.sendRedirect("index.jsp?status=add_success");

            } else {

                response.sendRedirect(
                        "index.jsp?status=add_fail&msg="
                                + java.net.URLEncoder.encode(result, "UTF-8"));
            }

        } catch (Exception e) {

            e.printStackTrace();
            response.sendRedirect("index.jsp?status=add_fail");
        }
    }

    // ================= UPDATE =================
    private void handleUpdate(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        try {

            String id = request.getParameter("memberId");

            if (id == null || id.trim().isEmpty()) {
                response.sendRedirect("index.jsp?status=update_fail");
                return;
            }

            Member m = new Member();
            m.setMemberID(id.trim());
            m.setFullName(request.getParameter("fullName"));
            m.setPhone(request.getParameter("phone"));
            m.setGymPackage(request.getParameter("package"));
            m.setStatus(request.getParameter("status"));

            MemberDAO dao = new MemberDAO();
            dao.updateMember(m);

            response.sendRedirect("index.jsp?status=update_success");

        } catch (Exception e) {

            e.printStackTrace();
            response.sendRedirect("index.jsp?status=update_fail");
        }
    }
}