<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="dbConnection.jsp" %>
<html>
<head>
<link rel="stylesheet" href="style.css">
<title>Login</title>
</head>
<body>

<div class="container">
<h2>Health Management Login</h2>

<form method="post">
Phone:
<input type="text" name="phone" required>

Password:
<input type="password" name="password" required>

<button type="submit" name="login">Login</button>
</form>

<p>New User? <a href="signup.jsp">Sign Up</a></p>

<%
if(request.getParameter("login") != null){
    String phone = request.getParameter("phone");
    String password = request.getParameter("password");

    PreparedStatement ps = con.prepareStatement(
        "SELECT * FROM users WHERE phone=? AND password=?");
    ps.setString(1, phone);
    ps.setString(2, password);

    ResultSet rs = ps.executeQuery();

    if(rs.next()){
        session.setAttribute("user_id", rs.getInt("id"));
        session.setAttribute("name", rs.getString("name"));
        session.setAttribute("role", rs.getString("role"));

        if(rs.getString("role").equals("patient")){
            response.sendRedirect("patientDashboard.jsp");
        } else {
            response.sendRedirect("doctorDashboard.jsp");
        }
    } else {
        out.println("<p style='color:red'>Invalid Phone or Password</p>");
    }
}
%>

</div>
</body>
</html>