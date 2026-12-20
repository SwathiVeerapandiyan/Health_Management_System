<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.sql.*" %>



<%
String url = "jdbc:mysql://localhost:3306/health_management";
String user = "root";
String pass = "";

Connection con = null;

try {
    Class.forName("com.mysql.jdbc.Driver");
    con = DriverManager.getConnection(url, user, pass);
} catch(Exception e) {
    out.println("Database Connection Failed: " + e);
}
%>
