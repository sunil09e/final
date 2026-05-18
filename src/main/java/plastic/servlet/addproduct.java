 package plastic.servlet;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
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
 * Servlet implementation class addproduct
 */
@WebServlet("/addproduct")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 1,  // 1MB
        maxFileSize = 1024 * 1024 * 10,       // 10MB
        maxRequestSize = 1024 * 1024 * 15     // 15MB
)
public class addproduct extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public addproduct() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub

	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);

		        String pname = request.getParameter("pname");
		        String pdesc = request.getParameter("pdesc");
		        String category = request.getParameter("category");
		        String pointsStr = request.getParameter("points");
		        int points = 0;
		        if (pointsStr != null && !pointsStr.isEmpty()) {
		            points = Integer.parseInt(pointsStr);
		        } else {
		            points = 0; // or handle error
		        }

		        String stockStr = request.getParameter("stock");
		        int stock = 0;
		        if (stockStr != null && !stockStr.isEmpty()) {
		            stock = Integer.parseInt(stockStr);
		        } else {
		            stock = 0; // or handle error
		        }

		        Part filePart = request.getPart("products");
		        
		        String fileName = null;
		        InputStream fileContent = null;

		        if (filePart != null && filePart.getSize() > 0) {
		            fileName = getFileName(filePart);  // manual extraction
		            fileContent = filePart.getInputStream();
		        }

		        java.sql.Connection con = null;
		        try {
		            con = Database.create();
		            String sql = "INSERT INTO eco_products (product_name, description, points_required, img_path, category, stock) VALUES (?,?,?,?,?,?)";
		            PreparedStatement ps = con.prepareStatement(sql);

		            ps.setString(1, pname);
		            ps.setString(2, pdesc);
		            ps.setInt(3, points);
		            ps.setString(4, fileName);
		            ps.setString(5, category);
		            ps.setInt(6, stock);

		            ps.executeUpdate();

		            response.sendRedirect("uploadecofriendyproduct.jsp?added=1");

		        } catch (Exception e) {
		            e.printStackTrace();
		            response.sendRedirect("addEcoProduct.jsp?error=1");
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
	