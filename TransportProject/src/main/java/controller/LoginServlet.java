package controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import util.DBConnector;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		response.setContentType("text/html");
		PrintWriter out = response.getWriter();

		String email = request.getParameter("email");   // admin username OR user email
		String pass = request.getParameter("pass");

		Connection con = null;
		PreparedStatement ps = null;
		ResultSet rs = null;

		try {

			con = DBConnector.getConnection();

			// 🔐 STEP 1: CHECK ADMIN TABLE
			String adminSql = "SELECT * FROM admin WHERE username=? AND password=?";
			ps = con.prepareStatement(adminSql);
			ps.setString(1, email);
			ps.setString(2, pass);

			rs = ps.executeQuery();

			if (rs.next()) {

				HttpSession session = request.getSession();
				session.setAttribute("adminid", rs.getInt("admin_id"));
				session.setAttribute("username", rs.getString("name")); // IMPORTANT
				session.setAttribute("role", "admin");

				response.sendRedirect("admin-dashboard.jsp");
				return;
			}

			rs.close();
			ps.close();

			// 👤 STEP 2: CHECK USER TABLE
			String userSql = "SELECT * FROM users WHERE email=? AND password=?";
			ps = con.prepareStatement(userSql);
			ps.setString(1, email);
			ps.setString(2, pass);

			rs = ps.executeQuery();

			if (rs.next()) {

				HttpSession session = request.getSession();
				session.setAttribute("userid", rs.getInt("user_id"));
				session.setAttribute("username", rs.getString("name"));
				session.setAttribute("email", rs.getString("email"));
				session.setAttribute("role", "user");

				response.sendRedirect("user-dashboard.jsp");

			} else {

				response.sendRedirect("Login.jsp?error=invalid");

			}

		} catch (Exception e) {
			out.println("<h3>Error : " + e.getMessage() + "</h3>");
			e.printStackTrace();
		} finally {

			try { if (rs != null) rs.close(); } catch (Exception e) {}
			try { if (ps != null) ps.close(); } catch (Exception e) {}
			try { if (con != null) con.close(); } catch (Exception e) {}

		}
	}
}