<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="dbConnection.jsp" %>
<%
if(session.getAttribute("role")==null || 
   !session.getAttribute("role").equals("doctor")){
    response.sendRedirect("login.jsp");
}
%>

<html>
<head>
<link rel="stylesheet" href="style.css">
<title>Doctor Dashboard</title>
</head>
<body>

<h2 style="text-align:center;color:#007BFF;">
Welcome Dr. <%=session.getAttribute("name")%>
</h2>

<div style="text-align:center;">
<a href="logout.jsp">Logout</a>
</div>

<table>
<tr>
<th>Patient</th>
<th>Blood</th>
<th>BP</th>
<th>Sugar</th>
<th>Height</th>
<th>Weight</th>
<th>Symptoms</th>
<th>Status</th>
<th>Action</th>
<th>Add Record</th>
</tr>

<%
int did = (Integer)session.getAttribute("user_id");

PreparedStatement ps = con.prepareStatement(
"SELECT * FROM appointments WHERE doctor_id=?");
ps.setInt(1,did);
ResultSet rs = ps.executeQuery();

while(rs.next()){
%>
<tr>
<td><%=rs.getString("patient_name")%></td>
<td><%=rs.getString("blood_group")%></td>
<td><%=rs.getString("bp")%></td>
<td><%=rs.getString("sugar")%></td>
<td><%=rs.getString("height")%></td>
<td><%=rs.getString("weight")%></td>
<td><%=rs.getString("symptoms")%></td>
<td><%=rs.getString("status")%></td>

<td>
<a href="doctorDashboard.jsp?approve=<%=rs.getInt("id")%>">Approve</a> |
<a href="doctorDashboard.jsp?reject=<%=rs.getInt("id")%>">Reject</a>
</td>

<td>
<a href="addRecord.jsp?pid=<%=rs.getInt("patient_id")%>&pname=<%=rs.getString("patient_name")%>">
Add
</a>
</td>

</tr>
<% } %>
</table>

<%
if(request.getParameter("approve")!=null){
PreparedStatement up = con.prepareStatement(
"UPDATE appointments SET status='Approved' WHERE id=?");
up.setInt(1,Integer.parseInt(request.getParameter("approve")));
up.executeUpdate();
response.sendRedirect("doctorDashboard.jsp");
}

if(request.getParameter("reject")!=null){
PreparedStatement up = con.prepareStatement(
"UPDATE appointments SET status='Rejected' WHERE id=?");
up.setInt(1,Integer.parseInt(request.getParameter("reject")));
up.executeUpdate();
response.sendRedirect("doctorDashboard.jsp");
}
%>

</body>
</html>