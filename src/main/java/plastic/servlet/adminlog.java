package plastic.servlet;

import java.io.IOException;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.mysql.jdbc.Connection;
import pastic.dbcon.Database;

/**
 * Servlet implementation class adminlog
 */
@WebServlet("/adminlog")
public class adminlog extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public adminlog() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
		String email = request.getParameter("adminmail");
		String password = request.getParameter("adminpassword");

		int z = 0;
		java.sql.Connection con = null;
		try {

			con = Database.create();
			Statement st = con.createStatement();

			ResultSet rs = st.executeQuery("SELECT * FROM `plastic_driven`.`admin` WHERE admin_email= '" + email
					+ "'and admin_password= '" + password + "'");

			while (rs.next()) {
				z = 1;
			}
			if (z == 0) {
				response.sendRedirect("error.jsp");

			} else {
                HttpSession session=request.getSession();
                
                session.setAttribute("mail", email);
				response.sendRedirect("Aadminhomepage.jsp");

			}

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
}