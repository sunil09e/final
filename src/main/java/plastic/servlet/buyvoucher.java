package plastic.servlet;

import java.io.IOException;
import java.sql.PreparedStatement;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.mysql.jdbc.Connection;

import pastic.dbcon.Database;

/**
 * Servlet implementation class buyvoucher
 */
@WebServlet("/buyvoucher")
public class buyvoucher extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public buyvoucher() {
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
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
		        String requestId = request.getParameter("request_id");
		        int currentPoints = Integer.parseInt(request.getParameter("current_points"));
                String name = request.getParameter("name");
		        String selected = request.getParameter("vouchername");
		        String[] parts = selected.split("-");
		        String voucherName = parts[0];
		        int voucherCost = Integer.parseInt(parts[1]);

		        // Check enough points
		        if (currentPoints < voucherCost) {
		            request.setAttribute("message", "Not enough points to buy this voucher!");
		            RequestDispatcher rd = request.getRequestDispatcher("voucher_success.jsp");
		            rd.forward(request, response);
		            return;
		        }

		        int newBalance = currentPoints - voucherCost;

		        try {
		            java.sql.Connection con = Database.create();

		            // Update points_table
		            PreparedStatement ps = con.prepareStatement(
		                "UPDATE points_table SET points=? WHERE request_id=?");
		            ps.setInt(1, newBalance);
		            ps.setString(2, requestId);
		            ps.executeUpdate();

		            // Insert purchased voucher
		            PreparedStatement ps2 = con.prepareStatement(
		                "INSERT INTO vouchers (request_id, vouchersname, cost,buyeduser) VALUES (?, ?, ?,? )");
		            ps2.setString(1, requestId);
		            ps2.setString(2, voucherName);
		            ps2.setInt(3, voucherCost);
		            ps2.setString(4,name);
		            ps2.executeUpdate();

		        } catch (Exception e) {
		            e.printStackTrace();
		        }

		        // Send to success page
		        request.setAttribute("voucher", voucherName);
		        request.setAttribute("cost", voucherCost);
		        request.setAttribute("remaining", newBalance);

		        RequestDispatcher rd = request.getRequestDispatcher("voucher_success.jsp");
		        rd.forward(request, response);
		    }
		

	}

