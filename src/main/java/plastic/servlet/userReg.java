package plastic.servlet;

import java.io.IOException;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.mysql.jdbc.Connection;

import pastic.dbcon.Database;

/**
 * Servlet implementation class userReg
 */
@WebServlet("/userReg")
public class userReg extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public userReg() {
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
		
		String username=request.getParameter("username");
		String usermail=request.getParameter("usermail");
		String userlocation=request.getParameter("userlocation");
		String password=request.getParameter("userpassword");
		String address=request.getParameter("address");
		String usercontact=request.getParameter("contact");
		
		HttpSession session=request.getSession();
		session.setAttribute("usermail", usermail);
		session.setAttribute("username", username);
		
		try (java.sql.Connection con=Database.create()){
			
			String sql="INSERT INTO `plastic_driven`.`user`(username,usermail,userlocation,userpassword,useraddress,usercontact,credit_points) VALUES (?,?,?,?,?,?,?)";
			PreparedStatement pstmt=con.prepareStatement(sql);
			
			pstmt.setString(1, username);
			pstmt.setString(2, usermail);
			pstmt.setString(3, userlocation);
			pstmt.setString(4,password);
			pstmt.setString(5,address);
			pstmt.setString(6, usercontact);
			pstmt.setString(7," ");
			  int rows = pstmt.executeUpdate();

	            if (rows > 0) {
	                response.sendRedirect("userlog.jsp");
	            } else {
	                response.sendRedirect("error.jsp?msg=Insert+Failed");
	            }
		}catch(Exception e) {
			e.getMessage();
		}

	}

}
