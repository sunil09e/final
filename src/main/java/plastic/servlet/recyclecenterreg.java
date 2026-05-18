package plastic.servlet;

import java.io.IOException;
import java.io.InputStream;
import java.sql.PreparedStatement;
import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import pastic.dbcon.Database;

/**
 * Servlet implementation class recyclecenterreg
 */
@WebServlet("/recyclecenterreg")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024,
        maxFileSize = 5 * 1024 * 1024,      // 5MB
        maxRequestSize = 10 * 1024 * 1024   // 10MB
)
public class recyclecenterreg extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public recyclecenterreg() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Retrieve fields from JSP form
        String centerName = request.getParameter("centername");
        String location = request.getParameter("centerlocation");
        String employeeName = request.getParameter("employeename");
        String contactNumber = request.getParameter("contactnumber");
        String employeeEmail = request.getParameter("employeemail");
        String employeeID = request.getParameter("employeeid");
        String password = request.getParameter("centerpassword");

        Part filePart = request.getPart("license"); // MUST MATCH JSP input
        String fileName = null;
        InputStream fileContent = null;

        if (filePart != null && filePart.getSize() > 0) {
            fileName = getFileName(filePart);  // manual extraction
            fileContent = filePart.getInputStream();
        }
        try {         
            java.sql.Connection con =Database.create();
                   
            String sql = "INSERT INTO `plastic_driven`.`recyclecenter` "
                       + "(center_name, center_location, employe_name, contact_number, emp_email, emp_id, password,center_license,admin_status)"
                       + " VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, centerName);
            ps.setString(2, location);
            ps.setString(3, employeeName);
            ps.setString(4, contactNumber);
            ps.setString(5, employeeEmail);
            ps.setString(6, employeeID);
            ps.setString(8, fileName);
            ps.setString(7, password);
            ps.setString(9, "requested");
            int row = ps.executeUpdate();

            if (row > 0) {
                response.sendRedirect("recyclecenterlog.jsp");
            } else {
                response.getWriter().println("<h2>Registration Failed</h2>");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h2>Error: " + e.getMessage() + "</h2>");
        }
    }

	private String getFileName(Part filePart) {

		 String contentDisp = filePart.getHeader("content-disposition");
	        String[] tokens = contentDisp.split(";");
	        for (String token : tokens) {
	            if (token.trim().startsWith("filename")) {
	                return token.substring(token.indexOf('=') + 1).trim().replace("\"", "");
	            }
	        }
	        return null;
	}
}
