<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register</title>

<link rel="stylesheet" href="css/style.css">

<style>
.register-container{
    width:450px;
    margin:50px auto;
}

.error{
    color:red;
    text-align:center;
    margin-bottom:15px;
}
</style>

</head>
<body>

<div class="register-container">

    <div class="card">

        <h2 style="text-align:center; margin-bottom:20px;">
            User Registration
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

        <form action="register" method="post">

            <label>Full Name</label>

            <input
                type="text"
                name="name"
                placeholder="Enter Full Name"
                required>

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
                Register
            </button>

        </form>

        <br>

        <p style="text-align:center;">
            Already have an account?
            <a href="login.jsp">Login Here</a>
        </p>

    </div>

</div>

</body>
</html>