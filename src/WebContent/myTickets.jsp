<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="dao.TicketDAO" %>
<%@ page import="model.Ticket" %>

<%
    if(session.getAttribute("userId") == null){
        response.sendRedirect("login.jsp");
        return;
    }

    int userId = (Integer) session.getAttribute("userId");

    TicketDAO ticketDAO = new TicketDAO();
    List<Ticket> tickets = ticketDAO.getTicketsByUserId(userId);
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Tickets</title>

<link rel="stylesheet" href="css/style.css">

<style>
.navbar{
    background:#2c3e50;
    color:white;
    padding:15px;
    display:flex;
    justify-content:space-between;
    align-items:center;
}

.navbar a{
    color:white;
    text-decoration:none;
    margin-left:15px;
}

.container{
    width:90%;
    margin:20px auto;
}

.status-open{
    color:red;
    font-weight:bold;
}

.status-progress{
    color:orange;
    font-weight:bold;
}

.status-resolved{
    color:green;
    font-weight:bold;
}
</style>

</head>
<body>

<div class="navbar">

    <h2>Customer Complaint Management System</h2>

    <div>
        <a href="dashboard.jsp">Dashboard</a>
        <a href="raiseTicket.jsp">Raise Ticket</a>
        <a href="logout">Logout</a>
    </div>

</div>

<div class="container">

    <div class="card">

        <h2 style="text-align:center;">
            My Complaints
        </h2>

        <table>

            <tr>
                <th>Ticket ID</th>
                <th>Category</th>
                <th>Subject</th>
                <th>Priority</th>
                <th>Status</th>
                <th>Created Date</th>
            </tr>

            <%
                if(tickets != null && !tickets.isEmpty()){

                    for(Ticket ticket : tickets){
            %>

            <tr>

                <td><%= ticket.getTicketId() %></td>

                <td><%= ticket.getCategory() %></td>

                <td><%= ticket.getSubject() %></td>

                <td><%= ticket.getPriority() %></td>

                <td>

                    <%
                        String status = ticket.getStatus();

                        if("Open".equalsIgnoreCase(status)){
                    %>

                        <span class="status-open">
                            <%= status %>
                        </span>

                    <%
                        }else if("In Progress".equalsIgnoreCase(status)){
                    %>

                        <span class="status-progress">
                            <%= status %>
                        </span>

                    <%
                        }else{
                    %>

                        <span class="status-resolved">
                            <%= status %>
                        </span>

                    <%
                        }
                    %>

                </td>

                <td><%= ticket.getCreatedAt() %></td>

            </tr>

            <%
                    }
                }else{
            %>

            <tr>
                <td colspan="6">
                    No complaints found.
                </td>
            </tr>

            <%
                }
            %>

        </table>

    </div>

</div>

</body>
</html>