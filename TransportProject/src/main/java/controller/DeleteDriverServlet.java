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
 * Servlet implementation class DeleteDriverServlet
 */
@WebServlet("/DeleteDriverServlet")
public class DeleteDriverServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public DeleteDriverServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int driverId = Integer.parseInt(request.getParameter("driver_id"));

        try{
            Connection con = DBConnector.getConnection();

            String sql = "DELETE FROM driver WHERE driver_id=?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, driverId);
            ps.executeUpdate();

            response.sendRedirect("DriverManagement.jsp");

        }catch(Exception e){
            e.printStackTrace();
        }
    }

}
