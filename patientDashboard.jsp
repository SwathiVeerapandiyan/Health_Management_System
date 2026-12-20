<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="dbConnection.jsp" %>
<%
if(session.getAttribute("role")==null || 
   !session.getAttribute("role").equals("patient")){
    response.sendRedirect("login.jsp");
}
%>

<html>
<head>
<link rel="stylesheet" href="style.css">
<title>Patient Dashboard</title>
</head>
<body>

<h2 style="text-align:center;color:#007BFF;">
Welcome <%=session.getAttribute("name")%> (Patient)
</h2>

<div style="text-align:center;">
<a href="bookAppointment.jsp">Book Appointment</a> |
<a href="logout.jsp">Logout</a>
</div>

<h3 style="text-align:center;">Your Appointments</h3>

<table>
<tr>
<th>Doctor</th>
<th>Date</th>
<th>Time</th>
<th>Status</th>
</tr>

<%
int pid = (Integer)session.getAttribute("user_id");

PreparedStatement ps = con.prepareStatement(
"SELECT * FROM appointments WHERE patient_id=?");
ps.setInt(1,pid);
ResultSet rs = ps.executeQuery();

while(rs.next()){
%>
<tr>
<td><%=rs.getString("doctor_name")%></td>
<td><%=rs.getDate("date")%></td>
<td><%=rs.getString("time")%></td>
<td><%=rs.getString("status")%></td>
</tr>
<% } %>

</table>
</body>
</html>