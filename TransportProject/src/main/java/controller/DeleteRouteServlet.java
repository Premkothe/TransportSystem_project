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
 * Servlet implementation class DeleteRouteServlet
 */
@WebServlet("/DeleteRouteServlet")
public class DeleteRouteServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public DeleteRouteServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        try {
            Connection con = DBConnector.getConnection();
            PreparedStatement ps = con.prepareStatement("DELETE FROM route WHERE route_id=?");
            ps.setInt(1, id);

            ps.executeUpdate();

            response.sendRedirect("RouteManagement.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

}
