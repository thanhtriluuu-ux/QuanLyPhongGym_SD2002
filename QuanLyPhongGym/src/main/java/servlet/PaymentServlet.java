package servlet;

import java.io.IOException;
import java.util.List;

import dao.PaymentDAO;
import entity.Payment;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/payment")
public class PaymentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String action = request.getParameter("action");

        // ================= THANH TOÁN =================
        if ("add".equals(action)) {

            String memberID = request.getParameter("memberID");
            String amountStr = request.getParameter("amount");

            if (memberID == null || amountStr == null
                    || memberID.trim().isEmpty()
                    || amountStr.trim().isEmpty()) {

                response.sendRedirect("index.jsp?payStatus=fail");
                return;
            }

            try {

                double amount = Double.parseDouble(amountStr.trim());

                Payment p = new Payment();
                p.setMemberID(memberID.trim());
                p.setAmount(amount);

                PaymentDAO paymentDAO = new PaymentDAO();

                boolean isSuccess = paymentDAO.addPayment(p);

                if (isSuccess) {
                    response.sendRedirect("index.jsp?payStatus=success");
                } else {
                    response.sendRedirect(
                            "index.jsp?payStatus=invalid_member");
                }

            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("index.jsp?payStatus=fail");
            }
        }
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("search".equals(action)) {

            String memberID = request.getParameter("memberID");
            String month = request.getParameter("month");
            String year = request.getParameter("year");

            PaymentDAO dao = new PaymentDAO();

            List<Payment> paymentList =
                    dao.searchPayments(memberID, month, year);

            request.setAttribute("paymentList", paymentList);

            request.getRequestDispatcher("index.jsp")
                   .forward(request, response);

            return;
        }

        response.sendRedirect("index.jsp");
    }
}