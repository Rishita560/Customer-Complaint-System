<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="dao.TicketDAO" %>
<%@ page import="model.Ticket" %>

<%
    if(session.getAttribute("role") == null ||
       !"admin".equalsIgnoreCase((String)session.getAttribute("role"))){

        response.sendRedirect("login.jsp");
        return;
    }

    TicketDAO ticketDAO = new TicketDAO();
    List<Ticket> tickets = ticketDAO.getAllTickets();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Tickets</title>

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
    width:95%;
    margin:20px auto;
}

table{
    width:100%;
    border-collapse:collapse;
    margin-top:20px;
}

table th,
table td{
    border:1px solid #ddd;
    padding:10px;
    text-align:center;
}

table th{
    background:#2c3e50;
    color:white;
}

select{
    padding:6px;
}

.update-btn{
    background:#27ae60;
    color:white;
    border:none;
    padding:8px 12px;
    border-radius:4px;
    cursor:pointer;
}

.update-btn:hover{
    background:#219150;
}

</style>

</head>
<body>

<div class="navbar">

    <h2>Admin Panel</h2>

    <div>
        <a href="adminDashboard.jsp">Dashboard</a>
        <a href="manageTickets.jsp">Manage Tickets</a>
        <a href="logout">Logout</a>
    </div>

</div>

<div class="container">

    <div class="card">

        <h2 style="text-align:center;">
            Manage Customer Complaints
        </h2>

        <table>

            <tr>
                <th>Ticket ID</th>
                <th>User ID</th>
                <th>Category</th>
                <th>Subject</th>
                <th>Priority</th>
                <th>Status</th>
                <th>Created Date</th>
                <th>Update Status</th>
            </tr>

            <%
                if(tickets != null && !tickets.isEmpty()){

                    for(Ticket ticket : tickets){
            %>

            <tr>

                <td><%= ticket.getTicketId() %></td>

                <td><%= ticket.getUserId() %></td>

                <td><%= ticket.getCategory() %></td>

                <td><%= ticket.getSubject() %></td>

                <td><%= ticket.getPriority() %></td>

                <td><%= ticket.getStatus() %></td>

                <td><%= ticket.getCreatedAt() %></td>

                <td>

                    <form action="updateTicket" method="post">

                        <input
                            type="hidden"
                            name="ticketId"
                            value="<%= ticket.getTicketId() %>">

                        <select name="status">

                            <option value="Open"
                                <%= "Open".equals(ticket.getStatus()) ? "selected" : "" %>>
                                Open
                            </option>

                            <option value="In Progress"
                                <%= "In Progress".equals(ticket.getStatus()) ? "selected" : "" %>>
                                In Progress
                            </option>

                            <option value="Resolved"
                                <%= "Resolved".equals(ticket.getStatus()) ? "selected" : "" %>>
                                Resolved
                            </option>

                        </select>

                        <button type="submit" class="update-btn">
                            Update
                        </button>

                    </form>

                </td>

            </tr>

            <%
                    }
                }else{
            %>

            <tr>
                <td colspan="8">
                    No tickets found.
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