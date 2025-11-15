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
  Connection conn=Dbcon.getconnection();
  String qry = "select distinct clientid,cname,id from cliorders";
  PreparedStatement ps = conn.prepareStatement(qry);
  ResultSet rs = ps.executeQuery();
  String qry1 = "select * from ordpay";
  PreparedStatement ps1 = conn.prepareStatement(qry1);
  ResultSet rs1 = ps1.executeQuery();
  String qry2 = "select * from classtatus";
  PreparedStatement ps2 = conn.prepareStatement(qry2);
  ResultSet rs2 = ps2.executeQuery();
  %>
  <div class="content">
    <div class="container">
    <a href="commodityhome.jsp" class="btn btn-outline-success">Go Back</a>
      <center><h1 class="mb">ORDER PRODUCTS</h1></center>
      <div class="table-responsive custom-table-responsive">
        <table class="table custom-table">
          <thead>
            <tr>  
              <th scope="col">
              </th>
              <th scope="col">Client ID</th>
              <th scope="col">Company Name</th>
              <th scope="col">Orders</th>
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
              <td><%=rs.getString(1)%></td>
              <td><%=rs.getString(2)%></td>
              <td><%=rs.getString(3)%></td>
              <td><%=rs1.getString(8)%></td>
              <td><%=rs2.getString(2)%></td>
              <td><form action="classord.jsp"><input type="hidden" name="id" value="<%=rs.getString("id")%>"><input type="submit" class="btn btn-outline-primary" value="View"></form></td>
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