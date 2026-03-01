package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import util.DBConnector;

/**
 * Servlet implementation class UpdateVehicleServlet
 */
@WebServlet("/UpdateVehicleServlet")
public class UpdateVehicleServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UpdateVehicleServlet() {
        super();
        // TODO Auto-generated constructor stub
    }


    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String vehicleNo = request.getParameter("vehicle_no");
        String type = request.getParameter("type");
        int capacity = Integer.parseInt(request.getParameter("capacity"));

        Connection con = null;
        PreparedStatement ps = null;

        try {
            con = DBConnector.getConnection();

            String sql = "UPDATE vehicle SET type=?, capacity=? WHERE vehicle_no=?";
            ps = con.prepareStatement(sql);

            ps.setString(1, type);
            ps.setInt(2, capacity);
            ps.setString(3, vehicleNo);

            int rowsUpdated = ps.executeUpdate();

            if (rowsUpdated > 0) {
                response.sendRedirect("VehicleManagement.jsp?msg=updated");
            } else {
                response.getWriter().println("Vehicle Update Failed!");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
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
