package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import util.DBConnection;

@WebServlet("/createTicket")
public class CreateTicketServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        String category = request.getParameter("category");
        String subject = request.getParameter("subject");
        String description = request.getParameter("description");
        String priority = request.getParameter("priority");

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement pst = con.prepareStatement(
                "INSERT INTO tickets (user_id, category, subject, description, priority, status, created_at) VALUES (?, ?, ?, ?, ?, ?, NOW())"
            )
        ) {

            pst.setInt(1, userId);
            pst.setString(2, category);
            pst.setString(3, subject);
            pst.setString(4, description);
            pst.setString(5, priority);
            pst.setString(6, "Open");

            int rows = pst.executeUpdate();

            if (rows > 0) {
                response.sendRedirect("myTickets.jsp");
            } else {
                request.setAttribute("errorMessage", "Failed to create ticket");
                request.getRequestDispatcher("raiseTicket.jsp").forward(request, response);
            }

        } catch (Exception e) {

            e.printStackTrace();
            request.setAttribute("errorMessage", "Something went wrong");
            request.getRequestDispatcher("raiseTicket.jsp").forward(request, response);

        }
    }
}