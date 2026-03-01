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
 * Servlet implementation class UpdateRouteServlet
 */
@WebServlet("/UpdateRouteServlet")
public class UpdateRouteServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UpdateRouteServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String source = request.getParameter("source");
        String destination = request.getParameter("destination");
        int distance = Integer.parseInt(request.getParameter("distance"));

        try {
            Connection con = DBConnector.getConnection();
            PreparedStatement ps = con.prepareStatement(
            		
                "UPDATE route SET source=?, destination=?, distance=? WHERE route_id=?");

            ps.setString(1, source);
            ps.setString(2, destination);
            ps.setInt(3, distance);
            ps.setInt(4, id);

            ps.executeUpdate();

            response.setContentType("text/html");
            response.getWriter().println(
                "<script>alert('Route Updated Successfully');window.location='RouteManagement.jsp';</script>");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
