//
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
//import pastic.dbcon.Database;
//
//@WebServlet("/RedeemcoProductServlet")
//public class RedeemcoProductServlet extends HttpServlet {
//    private static final long serialVersionUID = 1L;
//
//    public RedeemcoProductServlet() {
//        super();
//    }
//
//    @Override
//    protected void doPost(HttpServletRequest request, HttpServletResponse response)
//            throws ServletException, IOException {
//
//
//        String productIdStr = request.getParameter("productId");
//        int productId = Integer.parseInt(productIdStr);
//
//        HttpSession session = request.getSession();
//        String userId = session.getAttribute("userId").toString();
//
//        java.sql.Connection con = null;
//        try {
//            con = Database.create();
//
//            // Get product details
//            PreparedStatement ps = con.prepareStatement(
//                    "SELECT * FROM plastic_driven.eco_products WHERE id=?");
//            ps.setInt(1, productId);
//            ResultSet rs = ps.executeQuery();
//
//            if (rs.next()) {
//                request.setAttribute("productId", rs.getInt("id"));
//                request.setAttribute("productName", rs.getString("product_name"));
//                request.setAttribute("description", rs.getString("description"));
//                request.setAttribute("pointsRequired", rs.getInt("points_required"));
//                request.setAttribute("stock", rs.getInt("stock"));
//                request.setAttribute("category", rs.getString("category"));
//            }
//
//            // Get user points
//            PreparedStatement ps2 = con.prepareStatement(
//                    "SELECT credit_points FROM user WHERE id=?");
//            ps2.setString(1, userId);
//            ResultSet rs2 = ps2.executeQuery();
//
//            if (rs2.next()) {
//                request.setAttribute("userPoints", rs2.getInt("credit_points"));
//            }
//
//        } catch (Exception e) {
//            e.printStackTrace();
//        }
//        request.getRequestDispatcher("Redeempoints.jsp").forward(request, response);
//    }
//}
//

package plastic.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import pastic.dbcon.Database;

@WebServlet("/RedeemcoProductServlet")
public class RedeemcoProductServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Connection con = null;
        PreparedStatement ps = null;
        PreparedStatement ps2 = null;
        ResultSet rs = null;
        ResultSet rs2 = null;

        try {

            // Get product ID
            String productIdStr = request.getParameter("productId");

            int productId = 0;
            if (productIdStr != null && !productIdStr.trim().equals("")) {
                productId = Integer.parseInt(productIdStr);
            }

            // Get user session
            HttpSession session = request.getSession(false);

            if (session == null || session.getAttribute("userId") == null) {
                response.sendRedirect("login.jsp");
                return;
            }

            String userId = session.getAttribute("userId").toString();

            // Database connection
            con = Database.create();

            // ==============================
            // Get Product Details
            // ==============================

            ps = con.prepareStatement("SELECT * FROM eco_products WHERE id=?");
            ps.setInt(1, productId);

            rs = ps.executeQuery();

            if (rs.next()) {

                request.setAttribute("productId", rs.getInt("id"));
                request.setAttribute("productName", rs.getString("product_name"));
                request.setAttribute("description", rs.getString("description"));
                request.setAttribute("category", rs.getString("category"));

                int pointsRequired = 0;
                int stock = 0;

                String p = rs.getString("points_required");
                if (p != null && !p.equals("")) {
                    pointsRequired = Integer.parseInt(p);
                }

                String s = rs.getString("stock");
                if (s != null && !s.equals("")) {
                    stock = Integer.parseInt(s);
                }

                request.setAttribute("pointsRequired", pointsRequired);
                request.setAttribute("stock", stock);
            }

            // ==============================
            // Get User Points
            // ==============================

            ps2 = con.prepareStatement("SELECT credit_points FROM user WHERE id=?");
            ps2.setString(1, userId);

            rs2 = ps2.executeQuery();

            int userPoints = 0;

            if (rs2.next()) {

                String points = rs2.getString("credit_points");

                if (points != null && !points.equals("")) {
                    userPoints = Integer.parseInt(points);
                }
            }

            request.setAttribute("userPoints", userPoints);

        } catch (Exception e) {

            e.printStackTrace();
        }

        finally {

            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (rs2 != null) rs2.close(); } catch (Exception e) {}
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (ps2 != null) ps2.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}

        }

        // Forward to JSP
        request.getRequestDispatcher("Redeempoints.jsp").forward(request, response);
    }
}
