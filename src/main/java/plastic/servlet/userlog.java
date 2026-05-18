package plastic.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import cli.System.Net.WebRequestMethods.Http;
import pastic.dbcon.Database;

/**
 * Servlet implementation class userlog
 */
@WebServlet("/userlog")
public class userlog extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public userlog() {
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
		
		Connection con;
		String email = request.getParameter("usermail");	
		String ps = request.getParameter("userpassword");

		HttpSession session=request.getSession();
		
		session.setAttribute("useremail", email);
	
		int z=0;
		try {
			con= Database.create();
		Statement st = con.createStatement();
			ResultSet rs= st.executeQuery("SELECT * FROM `plastic_driven`.`user` WHERE usermail = '"+email+"'and userpassword= '"+ps+"'" );
		while(rs.next())
		{	
		z=1;
		session.setAttribute("userId",rs.getInt("id"));
		session.setAttribute("username", rs.getString("username"));
		response.sendRedirect("usermainpage.jsp");	
				}
		if(z==0) {
		
		response.sendRedirect("error.jsp");
		
		}else{
			
			
			
		}
			
		}catch (SQLException e) {
			e.printStackTrace();
		}
	}

}
