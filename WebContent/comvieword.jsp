<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.io.*"%>
<%@ page import="databaseconn.Dbcon"%>
<%@ page import = "java.sql.Connection" %>
<%@ page import = "java.sql.DriverManager" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.Blob" %>
<%@ page import="java.util.Random" %>
<%@ page import="java.sql.Connection" %>    
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html lang="en">
  <head>
    <!-- Required meta tags -->
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <link href="https://fonts.googleapis.com/css?family=Roboto:300,400&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="tcss/fonts/icomoon/style.css">
    <link rel="stylesheet" href="tcss/css/owl.carousel.min.css">
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="tcss/css/bootstrap.min.css">
    <!-- Style -->
    <link rel="stylesheet" href="tcss/css/style.css">
    <title>Order Products - Commodities</title>
  </head>
  <body>
  <%
  String ok = request.getParameter("id");
  System.out.println(ok);
  Connection conn=Dbcon.getconnection();
  String qry = "select * from cliorders where clientid='"+ok+"'";
  PreparedStatement ps = conn.prepareStatement(qry);
  ResultSet rs = ps.executeQuery();
  String qry1 = "select * from ordpay where clientid='"+ok+"'";
  PreparedStatement ps1 = conn.prepareStatement(qry1);
  ResultSet rs1 = ps1.executeQuery();
  String qry2 = "select * from classtatus where clientid='"+ok+"'";
  PreparedStatement ps2 = conn.prepareStatement(qry2);
  ResultSet rs2 = ps2.executeQuery();
  %>
  <div class="content">
    <div class="container">
    <a href="ordpro.jsp" class="btn btn-outline-success">Go Back</a>
      <center><h1 class="mb">CLIENT ORDERS</h1></center>
      <div class="table-responsive custom-table-responsive">
        <table class="table custom-table">
          <thead>
            <tr>  
              <th scope="col">
              </th>
              <th scope="col">Client ID</th>
              <th scope="col">Company Name</th>
              <th scope="col">Order ID</th>
              <th scope="col">Approval Status</th>
              <th scope="col">Classification</th>
              <th scope="col">View</th>
            </tr>
          </thead>
          <%
          while(rs.next() && rs1.next() && rs2.next()){
          %>
          <tbody>
            <tr scope="row">
              <th scope="row">
              </th>
              <td><%=rs.getString(2)%></td>
              <td><%=rs.getString(4)%></td>
              <td><%=rs.getString(1)%></td>
              <td><%=rs1.getString(8)%></td>
              <td><%=rs2.getString(2)%></td>
              <td><a href="classord.jsp?id=<%=rs.getString(2)%>" class="btn btn-outline-primary">View</a></td>
            </tr>
          </tbody>
          <%
          }
          %>
        </table>
      </div>
    </div>
  </div>
    <script src="tcss/js/jquery-3.3.1.min.js"></script>
    <script src="tcss/js/popper.min.js"></script>
    <script src="tcss/js/bootstrap.min.js"></script>
    <script src="tcss/js/main.js"></script>
  </body>
</html>