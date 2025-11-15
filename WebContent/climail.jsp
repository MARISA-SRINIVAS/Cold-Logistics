<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="databaseconn.Dbcon"%>
<%@ page  import="java.sql.*,java.util.*,java.io.*"%>
<%@ page import="java.io.*,java.util.*,javax.mail.*"%>
<%@ page import="javax.mail.internet.*,javax.activation.*"%>
<%@ page import="javax.servlet.http.*,javax.servlet.*" %>          
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
Multipart multipart = new MimeMultipart();
MimeBodyPart textPart = new MimeBodyPart();

try {
String a = request.getParameter("name");
String b = request.getParameter("pass");
String nn="provided";
textPart.setText("<html><head>"+
        "<style type=\"text/css\">" +
        "</style>"
      + "</head>"
      + "<p>"+"Your Client registration for Company '"+a+"' is accepted successfully.Your password is <b>'"+b+"'</b>."+"</p>"
      + "</html>",
      "ascii", "html");
multipart.addBodyPart(textPart);
String message1="Your Profile Accepted Successfully.Your password is '"+b+"'.";
String host="", user="", pass="";
host ="smtp.gmail.com";
user ="lingeshk.surya@gmail.com"; 
pass ="peukodyuzigblhxo"; 
String SSL_FACTORY = "javax.net.ssl.SSLSocketFactory";
String to ="lingeshk.surya@gmail.com";
String from ="lingeshk.surya@gmail.com";
String subject="Client Acceptance Information";
String messageText = message1;

boolean sessionDebug = true;

Properties props = System.getProperties();
props.put("mail.host",host);
props.put("mail.transport.protocol.","smtp");
props.put("mail.smtp.auth", "true");
props.put("mail.smtp.", "true");
props.put("mail.smtp.port", "465");
props.put("mail.smtp.socketFactory.fallback", "false");
props.put("mail.smtp.socketFactory.class", SSL_FACTORY);
Session mailSession = Session.getDefaultInstance(props,null);
mailSession.setDebug(sessionDebug);
Message msg = new MimeMessage(mailSession);
msg.setFrom(new InternetAddress(from));
InternetAddress[] address = {new InternetAddress(to)};
msg.setRecipients(Message.RecipientType.TO,address);
msg.setSubject(subject);
msg.setContent(messageText, "text/html");
msg.setContent(multipart);
Transport transport = mailSession.getTransport("smtp");
transport.connect(host,user,pass);
try {
transport.sendMessage(msg, msg.getAllRecipients());
}
catch (Exception err) {
out.println("message not successfully sended"); 
} 
transport.close();
String pstatus="Accepted";
Statement st2 = null;
ResultSet rs2=null;
Connection conn=Dbcon.getconnection();
String sql="update clientlog set status='"+pstatus+"' where id='"+b+"'";
PreparedStatement ps=conn.prepareStatement(sql);
int status = ps.executeUpdate();
if(status>0){
	%>
	<script>
	alert("Client Acceptance Details Successfully Send to Email");
	window.location="test5.jsp";
	</script>
	<% 
}
else{
	%>
	<script>
	alert("Not Sent Successfully");
	window.location="test5.jsp";
	</script>
<% 	
}
}catch(Exception ex){
	ex.printStackTrace();
}
%>
</body>
</html>