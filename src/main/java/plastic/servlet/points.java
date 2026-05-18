package plastic.servlet;

import java.io.IOException;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.mysql.jdbc.Connection;

import pastic.dbcon.Database;

/**
 * Servlet implementation class points
 */
@WebServlet("/points")
public class points extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public points() {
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
	        String requestId = request.getParameter("requestId");
	        String centerName = request.getParameter("centerName");
	        String totalKgStr = request.getParameter("Totalkg");
	        String recycleKgStr = request.getParameter("recycleKg");
	        String wastageKgStr = request.getParameter("wastageKg");
	        String recycledPlasticKgStr = request.getParameter("recycledPlasticKg");
	        String otherKgStr = request.getParameter("otherKg");
	        String requiredKgStr = request.getParameter("kg");
	        double kgs = Double.parseDouble(requiredKgStr);
	        int points = (int)(kgs * 10);    
	        java.sql.Connection con = null;
	        try {
	            con = Database.create();
	            String checkSql = "SELECT * FROM upload_request WHERE id = ? AND center_name = ? AND status = 'accept'";
	            PreparedStatement checkStmt = con.prepareStatement(checkSql);
	            checkStmt.setString(1, requestId);
	            checkStmt.setString(2, centerName);
	            ResultSet rs = checkStmt.executeQuery();
	            if (!rs.next()) {
	                request.setAttribute("msg", "Unauthorized: You cannot give points for this request.");
	                RequestDispatcher rd = request.getRequestDispatcher("error.jsp");
	                rd.forward(request, response);
	                return;
	            }
	            
	            
	            String contributorName = rs.getString("name");
	            String contributorContact = rs.getString("contact");
//	            String updateSql = "UPDATE upload_request SET center_actions = 'Collect', points = ? WHERE id = ?";
	            
	            String updateSql = "UPDATE upload_request SET "
	                    + "center_actions = 'Collect', "
	                    + "points = ?, "
	                    + "totalkg = ?, "
	                    + "usedkg = ?, "
	                    + "wastekg = ?, "
	                    + "usedkgplstics = ?, "
	                    + "usedkgothers = ?, "
	                    + "usedpoints = ? "
	                    + "WHERE id = ?";

	            PreparedStatement updatePstmt = con.prepareStatement(updateSql);
	            updatePstmt.setInt(1, points);
	        	updatePstmt.setString(2, String.valueOf(totalKgStr));
	            updatePstmt.setString(3, String.valueOf(recycleKgStr));
	            updatePstmt.setString(4, String.valueOf(wastageKgStr));
	            updatePstmt.setString(5, String.valueOf(recycledPlasticKgStr));
	            updatePstmt.setString(6, String.valueOf(otherKgStr));
	            updatePstmt.setString(7, String.valueOf(requiredKgStr));
	            updatePstmt.setString(8, requestId);

//	            updatePstmt.setString(2, requestId);
	            updatePstmt.executeUpdate();
	            
	            
	            String insertSql = "INSERT INTO points_table (request_id, name, contact, kg, points, center_name) VALUES (?, ?, ?, ?, ?, ?)";
	            PreparedStatement insertPstmt = con.prepareStatement(insertSql);
	          insertPstmt.setString(1, requestId);
	          insertPstmt.setString(2, contributorName);
	          insertPstmt.setString(3, contributorContact);
	          insertPstmt.setDouble(4,kgs);
	          insertPstmt.setInt(5, points);
	          insertPstmt.setString(6, centerName);
	          insertPstmt.executeUpdate();
	          String userupdate="UPDATE user SET credit_points = ? where id=?";
	          PreparedStatement pstmtuser=con.prepareStatement(userupdate);
	          pstmtuser.setInt(1,points);
	          pstmtuser.setString(2, requestId);
	          pstmtuser.executeUpdate();
	            response.sendRedirect("collectplasticgivepoints.jsp?success=1");
	        } catch (Exception e) {
	            e.printStackTrace();
	       
	            RequestDispatcher rd = request.getRequestDispatcher("error.jsp");
	            rd.forward(request, response);
	        } finally {
	            try { if (con != null) con.close(); } catch (Exception e) {}
	        }
	    }
	}
