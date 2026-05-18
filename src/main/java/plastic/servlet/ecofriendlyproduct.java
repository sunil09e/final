package plastic.servlet;

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.net.HttpURLConnection;
import java.net.URL;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

@WebServlet("/ecofriendlyproduct")
public class ecofriendlyproduct extends HttpServlet {

    private static final String API_KEY = "fccc9fc503b1876fe6127838b4a0612a265e4a2b91fc3bd4bedc68f4836f9937"; 

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	String query = request.getParameter("query");

    	if (query == null || query.trim().isEmpty()) {
    	    response.sendRedirect("search.jsp");
    	    return;
    	}

    	query = query.replace(" ", "+");

    	String apiUrl = "https://serpapi.com/search.json?engine=google_shopping&q="
    	                + query + "&api_key=" + API_KEY;

    	URL url = new URL(apiUrl);
    	HttpURLConnection con = (HttpURLConnection) url.openConnection();
    	con.setRequestMethod("GET");

    	int status = con.getResponseCode();

    	BufferedReader br;

    	if (status == 200) {
    	    br = new BufferedReader(new InputStreamReader(con.getInputStream()));
    	} else {
    	    br = new BufferedReader(new InputStreamReader(con.getErrorStream()));
    	    System.out.println("ERROR: " + status);
    	}

    	StringBuilder jsonResponse = new StringBuilder();
    	String line;

    	while ((line = br.readLine()) != null) {
    	    jsonResponse.append(line);
    	}
    	br.close();

    	JSONObject json = null;
		try {
			json = new JSONObject(jsonResponse.toString());
		} catch (JSONException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
    	JSONArray products = json.optJSONArray("shopping_results");

    	request.setAttribute("products", products);
    	request.getRequestDispatcher("searchresults.jsp").forward(request, response);

    }
}
