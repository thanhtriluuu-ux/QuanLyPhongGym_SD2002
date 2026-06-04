package servlet;

import java.io.IOException;

import dao.TrainerDAO;
import entity.Trainer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/trainer")
public class TrainerServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        Trainer t = new Trainer();

        t.setTrainerName(
            request.getParameter("trainerName"));

        t.setPhone(
            request.getParameter("phone"));

        TrainerDAO dao =
            new TrainerDAO();

        dao.addTrainer(t);

        response.sendRedirect("trainer.jsp");
    }
}