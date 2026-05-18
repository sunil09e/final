package plastic.servlet;

import java.io.IOException;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.mysql.jdbc.Connection;

import pastic.dbcon.Database;

/**
 * Servlet implementation class recyclecenterlog
 */
@WebServlet("/recyclecenterlog")
public class recyclecenterlog extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public recyclecenterlog() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String centername=request.getParameter("centername");
        String email = request.getParameter("usermail");
        String password = request.getParameter("userpassword");

        try {

            java.sql.Connection con = Database.create();
  
            String sql = "SELECT * FROM recyclecenter WHERE center_name=? AND emp_email=? AND password=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, centername);
            ps.setString(2, email);
            ps.setString(3, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
            	String status=rs.getString("admin_status");
               if(status.equalsIgnoreCase("Accept")) {
            	   HttpSession session = request.getSession();
                   session.setAttribute("centerID", rs.getString("emp_id"));
                   session.setAttribute("centerName", rs.getString("center_name"));
                   session.setAttribute("employeName", rs.getString("employe_name"));
                   session.setAttribute("location", rs.getString("center_location"));
                   
                   response.sendRedirect("recyclecenterdashboard.jsp");
               }else if(status.equalsIgnoreCase("requested")){
            	   System.out.println("Go to get Approve From admin");
               }else {
            	   System.out.println("");
               }
            } else{
                response.getWriter().println("<script>alert('Invalid Email or Password'); window.location='recyclecenterlog.jsp';</script>");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }}

}
