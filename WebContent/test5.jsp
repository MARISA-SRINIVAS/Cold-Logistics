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
    <title>Clients - Log Status</title>
  </head>
  <body>
  <%
  Connection conn=Dbcon.getconnection();
  String qry = "select * from clientlog";
  PreparedStatement ps = conn.prepareStatement(qry);
  ResultSet rs = ps.executeQuery();
  %>
  <div class="content">
    <div class="container">
    <a href="logstatus.jsp" class="btn btn-outline-success">Go Back</a>
      <center><h1 class="mb">CLIENT LOGS</h1></center>
      <div class="table-responsive custom-table-responsive">
        <table class="table custom-table">
          <thead>
            <tr>  
              <th scope="col">Company Name</th>
              <th scope="col">License Holder's Name</th>
              <th scope="col">Company Address</th>
              <th scope="col">State</th>
              <th scope="col">Contact Person's Name</th>
              <th scope="col">Contact Person's Phone</th>
              <th scope="col">Contact Person's Email</th>
              <th scope="col">Status</th>
              <th scope="col">Password</th>
              <th scope="col">Actions</th>
            </tr>
          </thead>
           <%
          while(rs.next()){
          %>
          <tbody>
            <tr scope="row">
              <td><%=rs.getString(2)%></td>
              <td><%=rs.getString(3)%></td>
              <td><%=rs.getString(4)%></td>
              <td><%=rs.getString(5)%></td>
              <td><%=rs.getString(6)%></td>
              <td><%=rs.getString(7)%></td>
              <td><%=rs.getString(8)%></td>
              <td><%=rs.getString(9)%></td>
              <td><%=rs.getInt(1)%></td>
              <td><a href="climail.jsp?name=<%=rs.getString(2)%>&&pass=<%=rs.getInt(1)%>" class="btn btn-outline-primary">Accept</a><br><br>
              <a href="codelete.jsp?id=<%=rs.getInt(1)%>" class="btn btn-outline-danger">Delete</a></td>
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