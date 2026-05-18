<%@ page import="java.sql.*, pastic.dbcon.Database" %>

<%
String id = request.getParameter("id");
String action = request.getParameter("action");

String status = "";

String name=session.getAttribute("centerName").toString();

if ("Collect".equals(action)) {
    status = "Collect";
} else if ("reject".equals(action)) {
    status = "rejected";
}

try {
    Connection con = Database.create();
    String sql = "UPDATE plastic_driven.upload_request SET  center_actions = ? WHERE id=?";
    PreparedStatement pst = con.prepareStatement(sql);
    pst.setString(1, action);
    pst.setString(2, id);
    pst.executeUpdate();

    response.sendRedirect("collectplasticgivepoints.jsp");  
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}
%>
