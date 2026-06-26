<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<%
    if(session.getAttribute("userId") == null){
        response.sendRedirect("login.jsp");
        return;
    }

    String userName = (String) session.getAttribute("userName");
int userId = (Integer) session.getAttribute("userId");

int totalTickets = 0;
int openTickets = 0;
int progressTickets = 0;
int resolvedTickets = 0;

try(
    Connection con = DBConnection.getConnection()
){
    PreparedStatement pst =
        con.prepareStatement(
            "SELECT status, COUNT(*) cnt " +
            "FROM tickets " +
            "WHERE user_id=? " +
            "GROUP BY status"
        );

    pst.setInt(1, userId);

    ResultSet rs = pst.executeQuery();

    while(rs.next()){

        String status = rs.getString("status");
        int count = rs.getInt("cnt");

        totalTickets += count;

        if("Open".equalsIgnoreCase(status)){
            openTickets = count;
        }
        else if("In Progress".equalsIgnoreCase(status)){
            progressTickets = count;
        }
        else if("Resolved".equalsIgnoreCase(status)){
    resolvedTickets = count;
}
    }

}catch(Exception e){
    e.printStackTrace();
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Dashboard</title>

<link rel="stylesheet" href="css/style.css">

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script src="js/chart.js"></script>
<script>
const openCount = <%= openTickets %>;
const progressCount = <%= progressTickets %>;
const resolvedCount = <%= resolvedTickets %>;
</script>

<style>
.navbar{
    background:#2c3e50;
    padding:15px;
    color:white;
    display:flex;
    justify-content:space-between;
    align-items:center;
}

.navbar a{
    color:white;
    text-decoration:none;
    margin-left:15px;
}

.chart-container{
    width:350px;
    height:350px;
    margin:30px auto;
}
</style>

</head>
<body>

<div class="navbar">

    <h2>Customer Complaint Management System</h2>

    <div>
        Welcome, <%= userName %>

        <a href="raiseTicket.jsp">Raise Ticket</a>
        <a href="myTickets.jsp">My Tickets</a>
        <a href="logout">Logout</a>
    </div>

</div>

<div class="container">

    <div class="dashboard">

        <div class="dashboard-card">
            <h2>Total Tickets</h2>
            <h1><%= totalTickets %></h1>
        </div>

        <div class="dashboard-card">
            <h2>Open</h2>
            <h1><%= openTickets %></h1>
        </div>

        <div class="dashboard-card">
            <h2>In Progress</h2>
            <h1><%= progressTickets %></h1>
        </div>

        <div class="dashboard-card">
            <h2>Resolved</h2>
            <h1><%= resolvedTickets %></h1>
        </div>

    </div>

    <div class="card chart-container">

        <h2 style="text-align:center; margin-bottom:20px;">
            Complaint Status Overview
        </h2>

        <canvas id="ticketChart"></canvas>

    </div>

</div>

</body>
</html>