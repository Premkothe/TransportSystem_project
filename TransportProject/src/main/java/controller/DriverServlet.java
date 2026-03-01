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

@WebServlet("/DriverServlet")
public class DriverServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String vehicleNo = request.getParameter("vehicle_no");
        String mobile = request.getParameter("mobile");

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            con = DBConnector.getConnection();

            // ✅ STEP 1: Check vehicle exists or not
            String checkVehicle = "SELECT * FROM vehicle WHERE vehicle_no=?";
            ps = con.prepareStatement(checkVehicle);
            ps.setString(1, vehicleNo);
            rs = ps.executeQuery();

            if (!rs.next()) {
                // ❌ Vehicle not exists
                response.setContentType("text/html");
                PrintWriter out = response.getWriter();
                out.println("<script>");
                out.println("alert('Vehicle Not Exists!');");
                out.println("location='DriverManagement.jsp';");
                out.println("</script>");
                return;
            }

            // ✅ STEP 2: Insert Driver
            String sql = "INSERT INTO driver(name, vehicle_no, mobile) VALUES(?,?,?)";
            ps = con.prepareStatement(sql);

            ps.setString(1, name);
            ps.setString(2, vehicleNo);
            ps.setString(3, mobile);

            ps.executeUpdate();

            response.sendRedirect("DriverManagement.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}