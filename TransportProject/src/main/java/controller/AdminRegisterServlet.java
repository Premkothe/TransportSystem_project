package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;


import util.DBConnector;

@WebServlet("/AdminRegisterServlet")
public class AdminRegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {

            Connection con = DBConnector.getConnection();

            // 🔍 Check if email already exists
            String checkSql = "SELECT * FROM admin WHERE email=?";
            PreparedStatement psCheck = con.prepareStatement(checkSql);
            psCheck.setString(1, email);

            ResultSet rs = psCheck.executeQuery();

            if (rs.next()) {

                response.getWriter().println(
                        "<script>alert(' Email already registered!');location='adminRegistration.jsp';</script>");

            } else {

                String insertSql = "INSERT INTO admin(name,email,password) VALUES(?,?,?)";
                PreparedStatement ps = con.prepareStatement(insertSql);

                ps.setString(1, name);
                ps.setString(2, email);
                ps.setString(3, password); // ⚠ Later use hashing

                int i = ps.executeUpdate();

                if (i > 0) {
                    response.getWriter().println(
                            "<script>alert(' Admin Registered Successfully');location='Login.jsp';</script>");
                } else {
                    response.getWriter().println(
                            "<script>alert(' Registration Failed');location='adminRegistration.jsp';</script>");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println(
                    "<script>alert('⚠ Something went wrong');location='adminRegistration.jsp';</script>");
        }
    }
}