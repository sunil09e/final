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
 * Servlet implementation class Redeemmoneys
 */
@WebServlet("/Redeemmoneys")
public class Redeemmoneys extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Redeemmoneys() {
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
	  private static final double RATE = 0.20; // (1 / 5)

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
	            throws ServletException, IOException {

	        String userId = request.getParameter("user_id");
	        int userPoints = Integer.parseInt(request.getParameter("points"));
	        int redeemPoints = Integer.parseInt(request.getParameter("redeem_points"));
	        String accountName = request.getParameter("account_name");
	        String accountNumber = request.getParameter("account_number");

	        if (redeemPoints > userPoints) {
	            request.setAttribute("error", "Not enough points to redeem!");
	            request.getRequestDispatcher("Exchangmoneyandvoucher.jsp").forward(request, response);
	            return;
	        }

	        // Convert points → INR
	        double money = redeemPoints * RATE;

	        // Deduct remaining points
	        int remainingPoints = userPoints - redeemPoints;
            int points=userPoints-redeemPoints;
            
            String updatepoints=String.valueOf(points);
	        // Create a unique request id
	        String requestId = "REQ" + System.currentTimeMillis();

	        try {
	                  Connection con=Database.create();
	            String sql = "INSERT INTO money_redeemhistory (request_id, redeemed_points, money_earned, remaining_points,user_id,acno,holdername) "
	                       + "VALUES (?, ?, ?, ?, ?,?,?)";
	            PreparedStatement ps = con.prepareStatement(sql);
	            ps.setString(1, requestId);
	            ps.setInt(2, redeemPoints);
	            ps.setDouble(3, money);
	            ps.setInt(4, remainingPoints);
	            ps.setString(5, userId);
	            ps.setString(6,accountName);
	            ps.setString(7, accountNumber);
	            ps.executeUpdate();

	            
	            String updtpoints="UPDATE points_table SET points=? WHERE request_id=?";
	            PreparedStatement pst=con.prepareStatement(updtpoints);
	            pst.setString(1, updatepoints);
	            pst.setString(2,userId);
	            pst.executeUpdate();
	            con.close();

	        } catch (Exception e) {
	            e.printStackTrace();
	        }

	        // Send values to JSP
	        request.setAttribute("request_id", requestId);
	        request.setAttribute("points", remainingPoints);
	        request.setAttribute("money", money);

	        request.getRequestDispatcher("Exchangmoneyandvoucher.jsp").forward(request, response);
	    }

}
