package controller;

import util.DBConnector;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/BookTripServlet")
public class BookTripServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("Login.jsp");
            return;
        }

        String username = session.getAttribute("username").toString();
        int routeId = Integer.parseInt(request.getParameter("route_id"));
        String vehicleNo = request.getParameter("vehicle_no");
        String tripDate = request.getParameter("trip_date");

        Connection con = null;
        PreparedStatement ps = null;

        try {

            con = DBConnector.getConnection();

            String sql = "INSERT INTO trip (trip_name, route_id, vehicle_no, trip_date, status) "
                       + "VALUES (?, ?, ?, ?, ?)";

            ps = con.prepareStatement(sql);

            ps.setString(1, username);          // trip_name = logged user
            ps.setInt(2, routeId);
            ps.setString(3, vehicleNo);
            ps.setDate(4, Date.valueOf(tripDate));
            ps.setString(5, "Pending");         // Default status

            int i = ps.executeUpdate();

            if (i > 0) {

                response.setContentType("text/html");
                response.getWriter().println(
                        "<script>"
                        + "alert('Trip Booking Request Sent! Waiting for Admin Approval.');"
                        + "window.location='user-dashboard.jsp';"
                        + "</script>"
                );

            } else {

                response.getWriter().println(
                        "<script>"
                        + "alert('Booking Failed!');"
                        + "window.location='BookTrip.jsp';"
                        + "</script>"
                );
            }

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try {
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}