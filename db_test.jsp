<%@ page import="java.sql.*" %>
<%
try {
  Class.forName("com.mysql.cj.jdbc.Driver");
  String url = "jdbc:mysql://localhost:3306/project";
  Connection c = DriverManager.getConnection(url, "root", "NewRoot#123");
  out.println("OK: Connected!");
  c.close();
} catch (Exception e) {
  application.log("DB test failed", e);
  out.println("FAIL: " + e.getClass().getName());
}
%>
