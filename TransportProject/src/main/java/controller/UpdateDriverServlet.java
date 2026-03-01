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
 * Servlet implementation class UpdateDriverServlet
 */
@WebServlet("/UpdateDriverServlet")
public class UpdateDriverServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UpdateDriverServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int driverId = Integer.parseInt(request.getParameter("driver_id"));
        String name = request.getParameter("name");
        String vehicleNo = request.getParameter("vehicle_no");
        String mobile = request.getParameter("mobile");

        try{
            Connection con = DBConnector.getConnection();

            String sql = "UPDATE driver SET name=?, vehicle_no=?, mobile=? WHERE driver_id=?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, name);
            ps.setString(2, vehicleNo);
            ps.setString(3, mobile);
            ps.setInt(4, driverId);

            ps.executeUpdate();

            response.sendRedirect("DriverManagement.jsp");

        }catch(Exception e){
            e.printStackTrace();
        }
    }
}
