package plastic.servlet;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class Redeemmoneyandvouchers
 */
@WebServlet("/Redeemmoneyandvouchers")
public class Redeemmoneyandvouchers extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Redeemmoneyandvouchers() {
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
		doGet(request, response);

		        String action = request.getParameter("action");
		        String requestId = request.getParameter("request_id");
		        int points = Integer.parseInt(request.getParameter("points"));
		        String name=request.getParameter("name");

		        if (action.equals("money")) {

		            // Convert points to INR
		            double conversionRate = 1.0; // 1 point = 1 INR (change if needed)
		            double amount = points * conversionRate;
                    
		       
		            request.setAttribute("request_id", requestId);
		            request.setAttribute("points", points);
		            request.setAttribute("money", amount);
		            request.setAttribute("name", name);

		            RequestDispatcher rd = request.getRequestDispatcher("redeem_money.jsp");
		            rd.forward(request, response);

		        } else if (action.equals("voucher")) {

		            request.setAttribute("request_id", requestId);
		            request.setAttribute("points", points);

		            RequestDispatcher rd = request.getRequestDispatcher("vouchers.jsp");
		            rd.forward(request, response);
		        }
		    }
	}

