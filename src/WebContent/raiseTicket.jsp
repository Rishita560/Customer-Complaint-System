<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    if(session.getAttribute("userId") == null){
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Raise Ticket</title>

<link rel="stylesheet" href="css/style.css">

<style>
.ticket-container{
    width:700px;
    margin:30px auto;
}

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
</style>

</head>
<body>

<div class="navbar">

    <h2>Customer Complaint Management System</h2>

    <div>
        <a href="dashboard.jsp">Dashboard</a>
        <a href="myTickets.jsp">My Tickets</a>
        <a href="logout.jsp">Logout</a>
    </div>

</div>

<div class="ticket-container">

    <div class="card">

        <h2 style="text-align:center; margin-bottom:20px;">
            Raise New Complaint
        </h2>

        <%
            String errorMessage =
                (String) request.getAttribute("errorMessage");

            if(errorMessage != null){
        %>

            <p style="color:red;text-align:center;">
                <%= errorMessage %>
            </p>

        <%
            }
        %>

        <form action="createTicket" method="post">

            <label>Complaint Category</label>

            <select name="category" required>
                <option value="">Select Category</option>
                <option value="Billing">Billing Issue</option>
                <option value="Account">Account Issue</option>
                <option value="Technical">Technical Issue</option>
                <option value="Service">Service Issue</option>
                <option value="Other">Other</option>
            </select>

            <label>Subject</label>

            <input
                type="text"
                name="subject"
                placeholder="Enter Complaint Subject"
                required>

            <label>Description</label>

            <textarea
                name="description"
                rows="6"
                placeholder="Describe your issue"
                required></textarea>

            <label>Priority</label>

            <select name="priority" required>
                <option value="">Select Priority</option>
                <option value="Low">Low</option>
                <option value="Medium">Medium</option>
                <option value="High">High</option>
            </select>

            <button type="submit">
                Submit Complaint
            </button>

        </form>

    </div>

</div>

</body>
</html>