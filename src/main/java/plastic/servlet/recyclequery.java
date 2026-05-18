package plastic.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import pastic.dbcon.Database;

/**
 * Servlet implementation class recyclequery
 */
@WebServlet("/recyclequery")
public class recyclequery extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public recyclequery() {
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

	        String name = request.getParameter("name");
	        String email = request.getParameter("email");
	        String message = request.getParameter("message");

	        try {
	            Connection con = Database.create(); // your DB connection class

	            String sql = "INSERT INTO centerqueries(name, email, message) VALUES (?, ?, ?)";
	            PreparedStatement ps = con.prepareStatement(sql);

	            ps.setString(1, name);
	            ps.setString(2, email);
	            ps.setString(3, message);

	            int i = ps.executeUpdate();

	            if (i > 0) {
	                response.sendRedirect("centerqueryraisepage.jsp");
	            } else {
	                response.getWriter().println("<h3>Error submitting query</h3>");
	            }

	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	    }

}
