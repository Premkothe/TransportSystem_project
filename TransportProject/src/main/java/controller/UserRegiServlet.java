package controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import util.DBConnector;

@WebServlet("/UserRegiServlet")
public class UserRegiServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		response.setContentType("text/html");
		PrintWriter out = response.getWriter();

		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		String cpassword = request.getParameter("cpassword");
		String address = request.getParameter("address");
		String contact = request.getParameter("contact");

		// Password validation
//		if (!password.equals(cpassword)) {
//			out.println("<h3 style='color:red'>Password & Confirm Password not matched</h3>");
//			return;
//		}

		try {
			Connection con = DBConnector.getConnection();

			String sql = "INSERT INTO users(name,email,password,address,contact) VALUES(?,?,?,?,?)";
			PreparedStatement ps = con.prepareStatement(sql);

			ps.setString(1, name);
			ps.setString(2, email);
			ps.setString(3, password);
			ps.setString(4, address);
			ps.setString(5, contact);

			int i = ps.executeUpdate();

			if (i > 0) {
				out.println("<h2 style='color:green'>Registration Successful 🚚</h2>");
				out.println("<a href='Login.jsp'>Go To Login</a>");
			} else {
				out.println("<h3 style='color:red'>Registration Failed</h3>");
			}

			ps.close();
			con.close();

		} catch (Exception e) {
			out.println("<h3 style='color:red'>Error : " + e.getMessage() + "</h3>");
			e.printStackTrace();
		}
	}
}