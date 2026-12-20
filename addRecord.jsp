<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="dbConnection.jsp" %>
<html>
<head>
<link rel="stylesheet" href="style.css">
<title>Add Record</title>
</head>
<body>

<div class="container">
<h2>Add Patient Record</h2>

<form method="post">

<input type="hidden" name="pid" value="<%=request.getParameter("pid")%>">
<input type="hidden" name="pname" value="<%=request.getParameter("pname")%>">

Fever:
<select name="fever">
<option>Yes</option>
<option>No</option>
</select>

BP:
<input type="text" name="bp">

Sugar:
<input type="text" name="sugar">

Height:
<input type="text" name="height">

Weight:
<input type="text" name="weight">

Blood Group:
<input type="text" name="blood">

Notes:
<textarea name="notes"></textarea>

<button type="submit" name="save">Save Record</button>

</form>

<%
if(request.getParameter("save")!=null){

PreparedStatement ps = con.prepareStatement(
"INSERT INTO patient_records(patient_id,patient_name,fever,bp,sugar,height,weight,blood_group,notes) VALUES(?,?,?,?,?,?,?,?,?)");

ps.setInt(1,Integer.parseInt(request.getParameter("pid")));
ps.setString(2,request.getParameter("pname"));
ps.setString(3,request.getParameter("fever"));
ps.setString(4,request.getParameter("bp"));
ps.setString(5,request.getParameter("sugar"));
ps.setString(6,request.getParameter("height"));
ps.setString(7,request.getParameter("weight"));
ps.setString(8,request.getParameter("blood"));
ps.setString(9,request.getParameter("notes"));

ps.executeUpdate();

out.println("<p style='color:green'>Record Added Successfully!</p>");
}
%>

</div>
</body>
</html>