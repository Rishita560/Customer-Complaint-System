package controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import service.TicketService;

@WebServlet("/adminDashboard")
public class AdminDashboardServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        TicketService service =
                new TicketService();

        request.setAttribute(
                "openCount",
                service.getTicketCountByStatus("Open"));

        request.setAttribute(
                "progressCount",
                service.getTicketCountByStatus("In Progress"));

        request.setAttribute(
        "resolvedCount",
        service.getTicketCountByStatus("Resolved"));

        request.getRequestDispatcher(
                "adminDashboard.jsp")
                .forward(request,response);
    }
}