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
<%@ page import="java.sql.*" %>  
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
PrintWriter ou = response.getWriter();
int i;
String m1 = ""+session.getAttribute("aaa")+"";
System.out.println(m1);
String m2 = ""+session.getAttribute("bbb")+"";
System.out.println("fileupload1 : "+m2);
System.out.println(m2);
String m3 = ""+session.getAttribute("ccc")+"";
System.out.println(m3);
try {
	Connection conn = Dbcon.getconnection();
	
	ServletContext context = getServletContext();	
	String cpath="D:/SURYA/COLD LOGISTICS/project/COLDLOGISTICS";
	String csv = cpath+"//WebContent//dataset//corders.csv";
	String qry =  "LOAD DATA INFILE '"+csv+"'" +
	        "INTO TABLE cliorders FIELDS TERMINATED BY ','" +
	        "OPTIONALLY ENCLOSED by '\"'" +"IGNORE 1 LINES";
	PreparedStatement st = conn.prepareStatement(qry);
	i = st.executeUpdate();
	
	String a = "null";
	
	String qry1 = "select * from cliorders where clientid='"+a+"'";
	PreparedStatement st1 = conn.prepareStatement(qry1);
	ResultSet rs = st1.executeQuery();
	
	if(rs.next()){
		
		String qry2 = "update cliorders set clientid='"+m2+"',cname='"+m3+"' where id='"+a+"'";
		PreparedStatement st2 = conn.prepareStatement(qry2);
		i = st2.executeUpdate();
		
		String qry3 = "update cliorders set quoteid='"+m1+"' where clientid='"+m2+"' and id='"+a+"'";
		PreparedStatement st3 = conn.prepareStatement(qry3);
		i = st3.executeUpdate();
		
		System.out.println("fileupload2 : "+m2);
		
		Random ran = new Random();
		int ss = ran.nextInt(100000);
		
		String qry4 = "update cliorders set id='"+ss+"' where quoteid='"+m1+"'";
		PreparedStatement st4 = conn.prepareStatement(qry4);
		i = st4.executeUpdate();
		
		String pp = "pending";
		String qry5 = "insert into ordadmin values('"+ss+"','"+m2+"','"+pp+"')";
		PreparedStatement st5 = conn.prepareStatement(qry5);
		i = st5.executeUpdate();
		
		System.out.println("fileupload3 : "+m2);
		
		if(i>0){
			
			Multipart multipart = new MimeMultipart();
			MimeBodyPart textPart = new MimeBodyPart();
			
			textPart.setText("<html><head>"+
			        "<style type=\"text/css\">" +
			        "</style>"
			      + "</head>"
			      + "<p>"+"Your order for quote id <b>'"+m1+"'</b> has been successfully done and your order id is <b>'"+ss+"'</b>.We will send payslip details to you soon via email."+"</p>"
			      + "</html>",
			      "ascii", "html");
			multipart.addBodyPart(textPart);
			String message1="Your Profile Accepted Successfully.Your password is .";
			String host="", user="", pass="";
			host ="smtp.gmail.com";
			user ="lingeshk.surya@gmail.com"; 
			pass ="peukodyuzigblhxo"; 
			String SSL_FACTORY = "javax.net.ssl.SSLSocketFactory";
			String to ="lingeshk.surya@gmail.com";
			String from ="lingeshk.surya@gmail.com";
			String subject="Order Upload Information";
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
			
			ou.print("<html><body><script>alert('Order Uploaded Successfully check your email for Order Id');</script></body></html>");
			RequestDispatcher rss = request.getRequestDispatcher("clilogg.jsp");
			rss.include(request, response); 
			
		}else{
			
			ou.print("<html><body><script>alert('Order Upload not Successful');</script></body></html>");
			RequestDispatcher rss = request.getRequestDispatcher("clilogg.jsp");
			rss.include(request, response); 

		}
		
	}

} catch (SQLException e1) {
	e1.printStackTrace();
}
%>
</body>
</html>