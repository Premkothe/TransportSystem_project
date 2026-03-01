package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import util.DBConnector;

/**
 * Servlet implementation class VehicleServlet
 */
@WebServlet("/VehicleServlet")
public class VehicleServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public VehicleServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String vehicleNo = request.getParameter("vehicle_no");
        String type = request.getParameter("type");
        int capacity = Integer.parseInt(request.getParameter("capacity"));

        Connection con = null;
        PreparedStatement psCheck = null;
        PreparedStatement psInsert = null;
        ResultSet rs = null;

        try {
            con = DBConnector.getConnection();

            // 🔹 Duplicate Check
            String checkSql = "SELECT vehicle_no FROM vehicle WHERE vehicle_no=?";
            psCheck = con.prepareStatement(checkSql);
            psCheck.setString(1, vehicleNo);
            rs = psCheck.executeQuery();

            if (rs.next()) {
                // Vehicle already exists
                response.sendRedirect("VehicleManagement.jsp?msg=duplicate");
                return;
            }

            // 🔹 Insert Vehicle
            String insertSql = "INSERT INTO vehicle (vehicle_no, type, capacity) VALUES (?, ?, ?)";
            psInsert = con.prepareStatement(insertSql);
            psInsert.setString(1, vehicleNo);
            psInsert.setString(2, type);
            psInsert.setInt(3, capacity);

            int rowsInserted = psInsert.executeUpdate();

            if (rowsInserted > 0) {
                response.sendRedirect("VehicleManagement.jsp?msg=added");
            } else {
                response.sendRedirect("VehicleManagement.jsp?msg=error");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("VehicleManagement.jsp?msg=error");
        } finally {
            try {
                if (rs != null) rs.close();
                if (psCheck != null) psCheck.close();
                if (psInsert != null) psInsert.close();
                if (con != null) con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}
