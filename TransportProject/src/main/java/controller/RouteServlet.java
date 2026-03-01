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
 * Servlet implementation class RouteServlet
 */@WebServlet("/RouteServlet")
 public class RouteServlet extends HttpServlet {

	 protected void doPost(HttpServletRequest request, HttpServletResponse response)
	 throws ServletException, IOException {

	  String source = request.getParameter("source");
	  String destination = request.getParameter("destination");
	  int distance = Integer.parseInt(request.getParameter("distance"));

	  try{
	   Connection con = DBConnector.getConnection();
	   PreparedStatement ps = con.prepareStatement(
	     "INSERT INTO route(source,destination,distance) VALUES(?,?,?)");

	   ps.setString(1,source);
	   ps.setString(2,destination);
	   ps.setInt(3,distance);

	   ps.executeUpdate();

	   ps.close();
	   con.close();

	   response.sendRedirect("RouteManagement.jsp");

	  }catch(Exception e){
	   e.printStackTrace();
	  }
	 }
	}