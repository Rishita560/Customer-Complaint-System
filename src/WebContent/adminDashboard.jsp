<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="util.DBConnection" %>

<%
    if(session.getAttribute("role") == null ||
       !"admin".equalsIgnoreCase((String)session.getAttribute("role"))){

        response.sendRedirect("login.jsp");
        return;
    }

    int totalUsers = 0;
    int totalTickets = 0;
    int openTickets = 0;
    int progressTickets = 0;
    int resolvedTickets = 0;

    try(
        Connection con = DBConnection.getConnection()
    ){

        PreparedStatement pst1 =
                con.prepareStatement("SELECT COUNT(*) FROM users");

        ResultSet rs1 = pst1.executeQuery();

        if(rs1.next()){
            totalUsers = rs1.getInt(1);
        }

        rs1.close();
        pst1.close();

        PreparedStatement pst2 =
                con.prepareStatement("SELECT COUNT(*) FROM tickets");

        ResultSet rs2 = pst2.executeQuery();

        if(rs2.next()){
            totalTickets = rs2.getInt(1);
        }

        rs2.close();
        pst2.close();

        PreparedStatement pst3 =
                con.prepareStatement(
                    "SELECT COUNT(*) FROM tickets WHERE status='Open'"
                );

        ResultSet rs3 = pst3.executeQuery();

        if(rs3.next()){
            openTickets = rs3.getInt(1);
        }

        rs3.close();
        pst3.close();

        PreparedStatement pst4 =
        con.prepareStatement(
            "SELECT COUNT(*) FROM tickets WHERE status='In Progress'"
        );

ResultSet rs4 = pst4.executeQuery();

if(rs4.next()){
    progressTickets = rs4.getInt(1);
}

rs4.close();
pst4.close();

PreparedStatement pst5 =
        con.prepareStatement(
            "SELECT COUNT(*) FROM tickets WHERE status='Resolved'"
        );

ResultSet rs5 = pst5.executeQuery();

if(rs5.next()){
    resolvedTickets = rs5.getInt(1);
}

rs5.close();
pst5.close();

    }catch(Exception e){
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>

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

.dashboard{
    display:flex;
    flex-wrap:wrap;
    gap:20px;
    margin-top:20px;
}

.dashboard-card{
    flex:1;
    min-width:220px;
    background:white;
    padding:20px;
    border-radius:10px;
    text-align:center;
    box-shadow:0 2px 10px rgba(0,0,0,0.1);
}

.dashboard-card h2{
    margin-bottom:10px;
}

.container{
    width:90%;
    margin:20px auto;
}

</style>

<script>

const openCount = <%= openTickets %>;
const progressCount = <%= progressTickets %>;
const resolvedCount = <%= resolvedTickets %>;

</script>

</head>
<body>

<div class="navbar">

    <h2>Admin Panel</h2>

    <div>
        <a href="adminDashboard">Dashboard</a>
        <a href="manageTickets.jsp">Manage Tickets</a>
        <a href="logout">Logout</a>
    </div>

</div>

<div class="container">

    <div class="dashboard">

        <div class="dashboard-card">
            <h2>Total Users</h2>
            <h1><%= totalUsers %></h1>
        </div>

        <div class="dashboard-card">
            <h2>Total Complaints</h2>
            <h1><%= totalTickets %></h1>
        </div>

        <div class="dashboard-card">
            <h2>Open Complaints</h2>
            <h1><%= openTickets %></h1>
        </div>

        <div class="dashboard-card">
    <h2>In Progress</h2>
    <h1><%= progressTickets %></h1>
</div>

        <div class="dashboard-card">
            <h2>Resolved Complaints</h2>
            <h1><%= resolvedTickets %></h1>
        </div>

    </div>

    <div class="card">

    <h2 style="text-align:center;">
        Complaint Status Overview
    </h2>

    <div style="width:350px;height:350px;margin:auto;">
        <canvas id="ticketChart"></canvas>
    </div>

</div>

</div>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script src="js/chart.js"></script>
</body>
</html>