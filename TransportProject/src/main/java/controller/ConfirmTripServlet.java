package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import util.DBConnector;

@WebServlet("/ConfirmTripServlet")
public class ConfirmTripServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int tripId = Integer.parseInt(request.getParameter("trip_id"));
        String action = request.getParameter("action");

        Connection con = null;
        PreparedStatement ps = null;

        try {
            con = DBConnector.getConnection();

            if ("confirm".equals(action)) {

                ps = con.prepareStatement(
                    "UPDATE trip SET status='Confirmed', journey_status='Started' WHERE trip_id=?"
                );
                ps.setInt(1, tripId);
                ps.executeUpdate();

                response.sendRedirect("TripManagement.jsp?success=confirmed");

            } else if ("reject".equals(action)) {

                ps = con.prepareStatement(
                    "UPDATE trip SET status='Rejected', journey_status='Not Started' WHERE trip_id=?"
                );
                ps.setInt(1, tripId);
                ps.executeUpdate();

                response.sendRedirect("TripManagement.jsp?success=rejected");
            }

        } catch (Exception e) {
            response.sendRedirect("TripManagement.jsp?error=exception");
        }
    }
}