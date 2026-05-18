<%@ page import="java.sql.*" %>
<%@ page import="pastic.dbcon.Database" %>

<%
    String id = request.getParameter("id");

    try {
        Connection con = Database.create();

        String sql = "UPDATE plastic_driven.recyclecenter SET admin_status='Accept' WHERE id=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setString(1, id);
        ps.executeUpdate();

        out.println("<script>alert('Recycle Center Approved Successfully');</script>");
        out.println("<script>window.location='AdminRecycleRequest.jsp';</script>");

    } catch (Exception e) {
        out.println(e);
    }
%>
