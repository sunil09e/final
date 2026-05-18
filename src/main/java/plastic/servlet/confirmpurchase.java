//package plastic.servlet;
//
//import java.io.IOException;
//import java.sql.PreparedStatement;
//import java.sql.ResultSet;
//
//import javax.servlet.ServletException;
//import javax.servlet.annotation.WebServlet;
//import javax.servlet.http.HttpServlet;
//import javax.servlet.http.HttpServletRequest;
//import javax.servlet.http.HttpServletResponse;
//import javax.servlet.http.HttpSession;
//
//import com.mysql.jdbc.Connection;
//
//import pastic.dbcon.Database;
//
///**
// * Servlet implementation class confirmpurchase
// */
//@WebServlet("/confirmpurchase")
//public class confirmpurchase extends HttpServlet {
//	private static final long serialVersionUID = 1L;
//       
//    /**
//     * @see HttpServlet#HttpServlet()
//     */
//    public confirmpurchase() {
//        super();
//        // TODO Auto-generated constructor stub
//    }
//
//	/**
//	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
//	 */
//	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
//		// TODO Auto-generated method stub
//		response.getWriter().append("Served at: ").append(request.getContextPath());
//	}
//
//	/**
//	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
//	 */
//	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
//		// TODO Auto-generated method stub
//		doGet(request, response);
//		        int productId = Integer.parseInt(request.getParameter("productId"));
//		        int pointsRequired = Integer.parseInt(request.getParameter("pointsRequired"));
//		        int quantity = Integer.parseInt(request.getParameter("quantity"));
//		        HttpSession session = request.getSession();
//		        int userId = (Integer) session.getAttribute("userId");
//
//		        try (java.sql.Connection con = Database.create()) {
//		            // Get user points
//		            PreparedStatement ps1 = con.prepareStatement("SELECT credit_points FROM user WHERE id=?");
//		            ps1.setInt(1, userId);
//		            ResultSet rs1 = ps1.executeQuery();
//		            int userPoints = 0;
//		            if (rs1.next()) userPoints = rs1.getInt("credit_points");
//
//		            int totalPointsNeeded = pointsRequired * quantity;
//		            if (userPoints < totalPointsNeeded) {
//		                response.getWriter().println("Insufficient credit points!");
//		                return;
//		            }
//
//		            // Check stock
//		            PreparedStatement ps2 = con.prepareStatement("SELECT stock FROM plastic_driven.eco_products WHERE id=?");
//		            ps2.setInt(1, productId);
//		            ResultSet rs2 = ps2.executeQuery();
//		            int stock = 0;
//		            if (rs2.next()) stock = rs2.getInt("stock");
//
//		            if (quantity > stock) {
//		                response.getWriter().println("Not enough stock available!");
//		                return;
//		            }
//
//		            // Deduct points and update stock
//		            PreparedStatement ps3 = con.prepareStatement("UPDATE user SET credit_points = credit_points - ? WHERE id=?");
//		            ps3.setInt(1, totalPointsNeeded);
//		            ps3.setInt(2, userId);
//		            ps3.executeUpdate();
//
//		            PreparedStatement ps4 = con.prepareStatement("UPDATE plastic_driven.eco_products SET stock = stock - ? WHERE id=?");
//		            ps4.setInt(1, quantity);
//		            ps4.setInt(2, productId);
//		            ps4.executeUpdate();
//
//		            // Insert into purchase history
//		            PreparedStatement ps5 = con.prepareStatement("INSERT INTO plastic_driven.purchase_history (user_id, product_id, quantity, points_spent, purchase_date) VALUES (?,?,?,?,NOW())");
//		            ps5.setInt(1, userId);
//		            ps5.setInt(2, productId);
//		            ps5.setInt(3, quantity);
//		            ps5.setInt(4, totalPointsNeeded);
//		            ps5.executeUpdate();
//
//		            request.setAttribute("pointsSpent", totalPointsNeeded);
//		            request.setAttribute("remainingPoints", userPoints - totalPointsNeeded);
//		            request.getRequestDispatcher("purchaseSuccess.jsp").forward(request, response);
//
//		        } catch (Exception e) {
//		            e.printStackTrace();
//		        }
//		    }
//}
//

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

import pastic.dbcon.Database;

@WebServlet("/confirmpurchase")
public class confirmpurchase extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public confirmpurchase() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.getWriter().append("Served at: ").append(request.getContextPath());
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ❌ Remove this line (causes illegal forward)
        // doGet(request, response);

        int productId = Integer.parseInt(request.getParameter("productId"));
        int pointsRequired = Integer.parseInt(request.getParameter("pointsRequired"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        HttpSession session = request.getSession();

        // FIXED: Convert String to int safely
        int user = Integer.parseInt(session.getAttribute("userId").toString());

        try (java.sql.Connection con = Database.create()) {

        	// ---------- Get User Points ----------
        	PreparedStatement ps1 = con.prepareStatement(
        	        "SELECT credit_points FROM user WHERE id=?");
        	ps1.setInt(1, user);

        	ResultSet rs1 = ps1.executeQuery();

        	int userPoints = 0;

        	if(rs1.next()){

        	    String pointsStr = rs1.getString("credit_points");

        	    if(pointsStr != null && !pointsStr.trim().equals("")){
        	        userPoints = Integer.parseInt(pointsStr);
        	    }
        	 }

            int totalPointsNeeded = pointsRequired * quantity;

            if (userPoints < totalPointsNeeded) {
                response.getWriter().println("Insufficient credit points!");
                return;
            }
 
            // --- Check stock ---
            PreparedStatement ps2 = con.prepareStatement(
                "SELECT stock FROM plastic_driven.eco_products WHERE id=?");
            ps2.setInt(1, productId);
            ResultSet rs2 = ps2.executeQuery();

            int stock = 0;
            if (rs2.next()) {
            	String stockStr = rs2.getString("stock");

            	if(stockStr != null && !stockStr.trim().equals("")){
            	    stock = Integer.parseInt(stockStr);
            	}

            }

            if (quantity > stock) {
                response.getWriter().println("Not enough stock available!");
                return;
            }

            // --- Deduct points ---
            PreparedStatement ps3 = con.prepareStatement(
                "UPDATE user SET credit_points = credit_points - ? WHERE id=?");
            ps3.setInt(1, totalPointsNeeded);
            ps3.setInt(2, user);
            ps3.executeUpdate();
//             deduct points to uploadRequest table
            PreparedStatement ps31 = con.prepareStatement(
                    "UPDATE upload_request SET points = points - ? WHERE id=?");
                ps31.setInt(1, totalPointsNeeded);
                ps31.setInt(2, user);
                ps31.executeUpdate();
//                deduct points to points table
                PreparedStatement ps312 = con.prepareStatement(
                        "UPDATE points_table SET points = points - ? WHERE request_id=?");
                    ps312.setInt(1, totalPointsNeeded);
                    ps312.setInt(2, user);
                    ps312.executeUpdate();
            // --- Deduct stock ---
            PreparedStatement ps4 = con.prepareStatement(
                "UPDATE plastic_driven.eco_products SET stock = stock - ? WHERE id=?");
            ps4.setInt(1, quantity);
            ps4.setInt(2, productId);
            ps4.executeUpdate();
     
            
            // --- Insert purchase history ---
            PreparedStatement ps5 = con.prepareStatement(
                "INSERT INTO plastic_driven.purchase_history (user_id, product_id, quantity, spent_point, purchase_date) VALUES (?,?,?,?,NOW())");
            ps5.setInt(1, user);
            ps5.setInt(2, productId);
            ps5.setInt(3, quantity);
            ps5.setInt(4, totalPointsNeeded);
            ps5.executeUpdate();

            // Forward to success page
            request.setAttribute("pointsSpent", totalPointsNeeded);
            request.setAttribute("remainingPoints", userPoints - totalPointsNeeded);
            request.getRequestDispatcher("purchasesuccess.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
