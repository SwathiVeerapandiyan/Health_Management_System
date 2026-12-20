<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="dbConnection.jsp" %>
<%
if(session.getAttribute("role")==null){
    response.sendRedirect("login.jsp");
}
%>

<html>
<head>
<link rel="stylesheet" href="style.css">
<title>Book Appointment</title>
</head>
<body>

<div class="container">
<h2>Book Appointment</h2>

<form method="post">

Select Doctor:
<select name="doctor_id" required>
<option value="">--Select--</option>
<%
PreparedStatement ps1 = con.prepareStatement(
"SELECT * FROM users WHERE role='doctor'");
ResultSet rs1 = ps1.executeQuery();
while(rs1.next()){
%>
<option value="<%=rs1.getInt("id")%>">
<%=rs1.getString("name")%>
</option>
<% } %>
</select>

Blood Group:
<select name="blood">
<option>A+</option>
<option>A-</option>
<option>B+</option>
<option>B-</option>
<option>O+</option>
<option>O-</option>
<option>AB+</option>
<option>AB-</option>
</select>

BP:
<input type="text" name="bp">

Sugar:
<input type="text" name="sugar">

Height:
<input type="text" name="height">

Weight:
<input type="text" name="weight">

Symptoms:
<input type="checkbox" name="symptoms" value="Fever"> Fever
<input type="checkbox" name="symptoms" value="Cold"> Cold
<input type="checkbox" name="symptoms" value="Headache"> Headache
<input type="checkbox" name="symptoms" value="Cough"> Cough

Problem:
<textarea name="problem"></textarea>

Date:
<input type="date" name="date" required>

Time:
<input type="time" name="time" required>

<button type="submit" name="book">Book</button>

</form>

<%
if(request.getParameter("book")!=null){

int patient_id = (Integer)session.getAttribute("user_id");
String patient_name = session.getAttribute("name").toString();

int doctor_id = Integer.parseInt(request.getParameter("doctor_id"));

PreparedStatement getDoc = con.prepareStatement(
"SELECT name FROM users WHERE id=?");
getDoc.setInt(1,doctor_id);
ResultSet rdoc = getDoc.executeQuery();
rdoc.next();
String doctor_name = rdoc.getString("name");

String blood = request.getParameter("blood");
String bp = request.getParameter("bp");
String sugar = request.getParameter("sugar");
String height = request.getParameter("height");
String weight = request.getParameter("weight");
String symptoms = request.getParameter("symptoms");
String problem = request.getParameter("problem");
String date = request.getParameter("date");
String time = request.getParameter("time");

PreparedStatement ps2 = con.prepareStatement(
"INSERT INTO appointments(patient_id,doctor_id,patient_name,doctor_name,blood_group,bp,sugar,height,weight,symptoms,problem,date,time) VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?)");

ps2.setInt(1,patient_id);
ps2.setInt(2,doctor_id);
ps2.setString(3,patient_name);
ps2.setString(4,doctor_name);
ps2.setString(5,blood);
ps2.setString(6,bp);
ps2.setString(7,sugar);
ps2.setString(8,height);
ps2.setString(9,weight);
ps2.setString(10,symptoms);
ps2.setString(11,problem);
ps2.setString(12,date);
ps2.setString(13,time);

ps2.executeUpdate();

out.println("<p style='color:green'>Appointment Booked!</p>");
}
%>

</div>
</body>
</html>