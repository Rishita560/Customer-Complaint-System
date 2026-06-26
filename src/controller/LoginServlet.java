package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import util.DBConnection;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {


        System.out.println("LoginServlet called");

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        System.out.println("Email = " + email);
        System.out.println("Password = " + password);

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement pst = con.prepareStatement(
                "SELECT user_id, name, role FROM users WHERE email = ? AND password = ?"
            )
        ) {

            pst.setString(1, email);
            pst.setString(2, password);

            try (ResultSet rs = pst.executeQuery()) {

                System.out.println("Query executed");

                if (rs.next()) {

                    System.out.println("User found in database");
                    System.out.println("Role = " + rs.getString("role"));

                    HttpSession session = request.getSession();

                    session.setAttribute("userId", rs.getInt("user_id"));
                    session.setAttribute("userName", rs.getString("name"));
                    session.setAttribute("role", rs.getString("role"));

                    if ("admin".equalsIgnoreCase(rs.getString("role"))) {
                        response.sendRedirect("adminDashboard");
                    } else {
                        response.sendRedirect("dashboard.jsp");
                    }

                } else {

                    System.out.println("User NOT found");

                    request.setAttribute("errorMessage", "Invalid email or password");
                    request.getRequestDispatcher("login.jsp").forward(request, response);

                }
            }

        } catch (Exception e) {

            e.printStackTrace();
            request.setAttribute("errorMessage", "Something went wrong");
            request.getRequestDispatcher("login.jsp").forward(request, response);

        }
    }
}