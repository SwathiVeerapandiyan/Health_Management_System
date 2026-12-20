<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="dbConnection.jsp" %>
<html>
<head>
<link rel="stylesheet" href="style.css">
<title>Sign Up</title>
</head>
<body>

<div class="container">
<h2>User Registration</h2>

<form method="post">
Name:
<input type="text" name="name" required>

Phone:
<input type="text" name="phone" required>

Email:
<input type="email" name="email" required>

Password:
<input type="password" name="password" required>

Confirm Password:
<input type="password" name="confirm" required>

Role:
<input type="radio" name="role" value="patient" required> Patient
<input type="radio" name="role" value="doctor" required> Doctor

<button type="submit" name="signup">Register</button>
</form>

<p>Already User? <a href="login.jsp">Login</a></p>

<%
if(request.getParameter("signup") != null){

    String name = request.getParameter("name");
    String phone = request.getParameter("phone");
    String email = request.getParameter("email");
    String password = request.getParameter("password");
    String confirm = request.getParameter("confirm");
    String role = request.getParameter("role");

    if(password.equals(confirm)){

        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO users(name,phone,email,password,role) VALUES(?,?,?,?,?)");

        ps.setString(1,name);
        ps.setString(2,phone);
        ps.setString(3,email);
        ps.setString(4,password);
        ps.setString(5,role);

        ps.executeUpdate();

        out.println("<p style='color:green'>Registration Successful!</p>");
    } else {
        out.println("<p style='color:red'>Passwords do not match</p>");
    }
}
%>

</div>
</body>
</html>