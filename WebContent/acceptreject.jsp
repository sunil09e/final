<%@ page import="java.sql.*, pastic.dbcon.Database" %>

<%
String id = request.getParameter("id");
String action = request.getParameter("action");

String status = "";

String name=session.getAttribute("centerName").toString();

if ("accept".equals(action)) {
    status = "accept";
} else if ("reject".equals(action)) {
    status = "rejected";
}

try {
    Connection con = Database.create();
    String sql = "UPDATE plastic_driven.upload_request SET  status=?, center_name = ? WHERE id=?";
    PreparedStatement pst = con.prepareStatement(sql);
    pst.setString(1, status);
    pst.setString(2, name);
    pst.setString(3, id);
    pst.executeUpdate();

    response.sendRedirect("acceptthewastecollect.jsp");  // redirect back to main table page
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}
%>
