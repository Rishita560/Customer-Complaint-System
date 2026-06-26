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

@WebServlet("/updateTicket")
public class UpdateTicketServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("role") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String role = (String) session.getAttribute("role");

        if (!"admin".equalsIgnoreCase(role)) {
            response.sendRedirect("dashboard.jsp");
            return;
        }

        int ticketId = Integer.parseInt(request.getParameter("ticketId"));
        String status = request.getParameter("status");

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement pst = con.prepareStatement(
                "UPDATE tickets SET status = ? WHERE ticket_id = ?"
            )
        ) {

            pst.setString(1, status);
            pst.setInt(2, ticketId);

            int rows = pst.executeUpdate();

            if (rows > 0) {
                response.sendRedirect("manageTickets.jsp");
            } else {
                request.setAttribute("errorMessage", "Ticket update failed");
                request.getRequestDispatcher("manageTickets.jsp").forward(request, response);
            }

        } catch (Exception e) {

            e.printStackTrace();
            request.setAttribute("errorMessage", "Something went wrong");
            request.getRequestDispatcher("manageTickets.jsp").forward(request, response);

        }
    }
}