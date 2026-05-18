package plastic.servlet;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import pastic.dbcon.Database;

@WebServlet("/uploadplastic")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2,   // 2MB
    maxFileSize = 1024 * 1024 * 10,        // 10MB
    maxRequestSize = 1024 * 1024 * 50      // 50MB
)
public class uploadplastic extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        String name = request.getParameter("name");
        String contact = request.getParameter("contact");
        String location = request.getParameter("location");
        LocalDateTime now = LocalDateTime.now();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
        String currentTime = now.format(formatter);
        String address = request.getParameter("address");

        // 🔹 Get file
        Part filePart = request.getPart("plastics");
        
        String fileName = null;
        InputStream fileContent = null;

        if (filePart != null && filePart.getSize() > 0) {
            fileName = getFileName(filePart);  // manual extraction
            fileContent = filePart.getInputStream();
        }
        // 🔹 Save to Database
        try (Connection con = Database.create()) {

            String sql = "INSERT INTO upload_request "
                    + "(name, contact, location, plasticimg, status, center_name, center_actions, points,created_at,address,totalkg,usedkg,wastekg,usedkgplstics,usedkgothers,usedpoints) "
                    + "VALUES (?, ?, ?, ?, ?, ?, ?,?,?,?,?,?,?,?,?,?)";

            PreparedStatement pstmt = con.prepareStatement(sql);
            pstmt.setString(1, name);
            pstmt.setString(2, contact);
            pstmt.setString(3, location);
            pstmt.setString(4, fileName);
            pstmt.setString(5, "requested");
            pstmt.setString(6, "");
            pstmt.setString(7, "");
            pstmt.setString(8, "");
            pstmt.setString(9, currentTime);
            pstmt.setString(10,address );
            pstmt.setString(11,"");
            pstmt.setString(12,"");
            pstmt.setString(13,"");
            pstmt.setString(14,"");
            pstmt.setString(15,"");
pstmt.setString(16,"");
            int row = pstmt.executeUpdate();

            if (row > 0) {
                response.sendRedirect("uploadplasticwaste.jsp?success=1");
            } else {
                response.getWriter().println("Database Insert Failed!");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Database Error: " + e.getMessage());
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
