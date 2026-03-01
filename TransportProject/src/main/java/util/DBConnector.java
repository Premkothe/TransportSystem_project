package util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnector {

	public static Connection getConnection()
	{
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			String url="jdbc:mysql://localhost:3306/transportSystem";
			String user="root";
			String pass="9699";
			Connection con=DriverManager.getConnection(url,user,pass);
			System.out.println("Connection successfull");
			return con;
			
		}catch (Exception e) {
			System.out.println(e);
		}
		return null;
	}
	
	public static void main(String[] args) {
		Connection con= DBConnector.getConnection();
		System.out.println(con);
	}
	
}
