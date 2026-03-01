<%@page import="java.sql.*"%>

<%
int userId = Integer.parseInt(request.getParameter("user_id"));
String name = request.getParameter("name");
String email = request.getParameter("email");
String password = request.getParameter("password");
String address = request.getParameter("address");
String contact = request.getParameter("contact");

try{
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/transportSystem",
            "root",
            "9699"
        );

    PreparedStatement ps = con.prepareStatement(
        "UPDATE users SET name=?, email=?, password=?, address=?, contact=? WHERE user_id=?"
    );

    ps.setString(1, name);
    ps.setString(2, email);
    ps.setString(3, password);
    ps.setString(4, address);
    ps.setString(5, contact);
    ps.setInt(6, userId);

    int i = ps.executeUpdate();

    if(i > 0){
%>

        <script>
            alert("Profile Updated Successfully!");
            window.location="user-dashboard.jsp";
        </script>

<%
    }else{
%>

        <script>
            alert("Update Failed!");
            window.location="Profile.jsp";
        </script>

<%
    }

}catch(Exception e){
    out.println(e);
}
%>