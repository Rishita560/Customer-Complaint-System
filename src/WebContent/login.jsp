<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>

<link rel="stylesheet" href="css/style.css">

<style>
.login-container{
    width:400px;
    margin:80px auto;
}

.error{
    color:red;
    margin-bottom:15px;
    text-align:center;
}
</style>

</head>
<body>

<div class="login-container">

    <div class="card">

        <h2 style="text-align:center; margin-bottom:20px;">
            User Login
        </h2>

        <%
            String errorMessage =
                (String) request.getAttribute("errorMessage");

            if(errorMessage != null){
        %>

            <p class="error"><%= errorMessage %></p>

        <%
            }
        %>

        <form action="login" method="post">

            <label>Email</label>

            <input
                type="email"
                name="email"
                placeholder="Enter Email"
                required>

            <label>Password</label>

            <input
                type="password"
                name="password"
                placeholder="Enter Password"
                required>

            <button type="submit">
                Login
            </button>

        </form>

        <br>

        <p style="text-align:center;">
            Don't have an account?
            <a href="register.jsp">Register Here</a>
        </p>

    </div>

</div>

</body>
</html>