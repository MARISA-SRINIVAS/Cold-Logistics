package databaseconn;

import java.sql.Connection;
import java.sql.DriverManager;

public class Dbcon {
	static Connection con;
	public static Connection getconnection() {
		try
		{
			Class.forName("com.mysql.jdbc.Driver");	
			con = DriverManager.getConnection("jdbc:mysql://localhost:3306/coldlogistics","root","root");
		}
		catch(Exception e)
		{
			System.out.println("class error");
		}
		return con;
	}
}
