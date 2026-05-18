<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="pastic.dbcon.Database"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>EcoCycle | Plastic Collection</title>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
:root {
	--primary: #4CAF50;
	--primary-light: #81C784;
	--primary-dark: #388E3C;
	--secondary: #8BC34A;
	--accent: #AED581;
	--light-bg: #F1F8E9;
	--card-bg: #ffffff;
	--text-dark: #2E7D32;
	--text-light: #689F38;
	--pending: #FFB74D;
	--collect: #66BB6A;
	--rejected: #EF5350;
	--points: #FF9800;
	--border-light: #C8E6C9;
}

* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

body {
	background-color: var(--light-bg);
	color: var(--text-dark);
	line-height: 1.6;
}

.container {
	max-width: 1400px;
	margin: 0 auto;
	padding: 20px;
}

header {
	background: linear-gradient(135deg, var(--primary), var(--primary-dark));
	color: white;
	padding: 20px 0;
	box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
	margin-bottom: 30px;
	border-bottom: 3px solid var(--accent);
}

.header-content {
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.logo {
	display: flex;
	align-items: center;
	gap: 15px;
}

.logo i {
	font-size: 2.5rem;
}

.logo h1 {
	font-size: 1.8rem;
	font-weight: 600;
}

.logo span {
	color: var(--accent);
}

.user-info {
	display: flex;
	align-items: center;
	gap: 10px;
	background: rgba(255, 255, 255, 0.3);
	padding: 8px 15px;
	border-radius: 20px;
	backdrop-filter: blur(5px);
}

.user-info i {
	font-size: 1.2rem;
}

.dashboard-header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 25px;
	padding: 20px;
	background: white;
	border-radius: 12px;
	box-shadow: 0 4px 6px rgba(76, 175, 80, 0.1);
	border: 1px solid var(--border-light);
}

.dashboard-header h2 {
	color: var(--text-dark);
	font-weight: 600;
	font-size: 1.8rem;
	display: flex;
	align-items: center;
	gap: 10px;
}

.dashboard-header h2 i {
	color: var(--primary);
}

.location-badge {
	background: var(--primary-light);
	color: white;
	padding: 8px 16px;
	border-radius: 20px;
	font-weight: 500;
	display: flex;
	align-items: center;
	gap: 8px;
}

.stats-cards {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
	gap: 20px;
	margin-bottom: 30px;
}

.stat-card {
	background: white;
	border-radius: 12px;
	box-shadow: 0 4px 6px rgba(76, 175, 80, 0.1);
	padding: 25px 20px;
	text-align: center;
	transition: transform 0.3s ease, box-shadow 0.3s ease;
	border-top: 4px solid var(--primary);
	position: relative;
	overflow: hidden;
}

.stat-card::before {
	content: "";
	position: absolute;
	top: 0;
	left: 0;
	right: 0;
	height: 4px;
	background: linear-gradient(to right, var(--primary), var(--accent));
}

.stat-card:hover {
	transform: translateY(-5px);
	box-shadow: 0 8px 15px rgba(76, 175, 80, 0.2);
}

.stat-card i {
	font-size: 2.8rem;
	margin-bottom: 15px;
	opacity: 0.9;
}

.stat-card.total i {
	color: var(--primary);
}

.stat-card.pending i {
	color: var(--pending);
}

.stat-card.collect i {
	color: var(--collect);
}

.stat-card.rejected i {
	color: var(--rejected);
}

.stat-card h3 {
	font-size: 2.2rem;
	margin-bottom: 8px;
	color: var(--text-dark);
	font-weight: 700;
}

.stat-card p {
	color: var(--text-light);
	font-weight: 500;
	font-size: 1rem;
}

.table-container {
	background: white;
	border-radius: 12px;
	box-shadow: 0 4px 6px rgba(76, 175, 80, 0.1);
	padding: 25px;
	overflow-x: auto;
	margin-bottom: 30px;
	border: 1px solid var(--border-light);
}

table {
	width: 100%;
	border-collapse: collapse;
	min-width: 1000px;
}

thead {
	background: linear-gradient(135deg, var(--primary-light), var(--primary));
	color: white;
}

th {
	padding: 18px 15px;
	text-align: left;
	font-weight: 600;
	border: none;
}

td {
	padding: 15px;
	text-align: left;
	border-bottom: 1px solid var(--border-light);
}

tbody tr {
	transition: all 0.3s ease;
}

tbody tr:hover {
	background-color: rgba(129, 199, 132, 0.1);
}

.plastic-image {
	width: 80px;
	height: 80px;
	object-fit: cover;
	border-radius: 8px;
	box-shadow: 0 2px 4px rgba(76, 175, 80, 0.2);
	border: 2px solid var(--border-light);
	transition: transform 0.3s ease;
}

.plastic-image:hover {
	transform: scale(1.05);
}

.status {
	padding: 8px 16px;
	border-radius: 20px;
	font-size: 0.85rem;
	font-weight: 600;
	text-transform: capitalize;
	display: inline-block;
	text-align: center;
	min-width: 100px;
	letter-spacing: 0.5px;
}

.status-pending {
	background-color: #FFF3E0;
	color: #EF6C00;
	border: 1px solid #FFCC80;
}

.status-collect {
	background-color: #E8F5E9;
	color: var(--collect);
	border: 1px solid #A5D6A7;
}

.status-rejected {
	background-color: #FFEBEE;
	color: var(--rejected);
	border: 1px solid #EF9A9A;
}

.status-accept {
	background-color: #E3F2FD;
	color: #1976D2;
	border: 1px solid #90CAF9;
}

.action-btns {
	display: flex;
	gap: 10px;
	flex-wrap: wrap;
}

.action-btn {
	padding: 8px 16px;
	border: none;
	border-radius: 6px;
	font-weight: 500;
	cursor: pointer;
	transition: all 0.3s ease;
	display: inline-flex;
	align-items: center;
	gap: 5px;
	font-size: 0.9rem;
}

.collect-btn {
	background-color: var(--collect);
	color: white;
}

.collect-btn:hover {
	background-color: #4CAF50;
	transform: translateY(-2px);
	box-shadow: 0 4px 8px rgba(76, 175, 80, 0.3);
}

.points-btn {
	background-color: var(--points);
	color: white;
}

.points-btn:hover {
	background-color: #F57C00;
	transform: translateY(-2px);
	box-shadow: 0 4px 8px rgba(255, 152, 0, 0.3);
}

.no-action {
	color: var(--text-light);
	font-style: italic;
	padding: 8px 0;
}

footer {
	text-align: center;
	margin-top: 40px;
	padding: 25px;
	color: var(--text-light);
	font-size: 0.9rem;
	border-top: 2px solid var(--border-light);
	background: white;
	border-radius: 12px;
	box-shadow: 0 4px 6px rgba(76, 175, 80, 0.1);
}

.no-data {
	text-align: center;
	padding: 60px 40px;
	color: var(--text-light);
}

.no-data i {
	font-size: 4rem;
	margin-bottom: 20px;
	color: var(--primary-light);
	opacity: 0.7;
}

.no-data h3 {
	font-size: 1.5rem;
	margin-bottom: 10px;
	color: var(--text-dark);
}

@media ( max-width : 768px) {
	.stats-cards {
		grid-template-columns: repeat(2, 1fr);
	}
	.header-content {
		flex-direction: column;
		gap: 15px;
		text-align: center;
	}
	.dashboard-header {
		flex-direction: column;
		gap: 15px;
		text-align: center;
	}
	.action-btns {
		flex-direction: column;
	}
}
</style>
</head>
<body>
	<header>
		<div class="container">
			<div class="header-content">
				<div class="logo">
					<i class="fas fa-recycle"></i>
					<h1>
						Eco<span>Cycle</span> Center
					</h1>
				</div>
				<%
                String name=session.getAttribute("centerName").toString();	
                %>
				<div class="user-info">
					<i class="fas fa-user-circle"></i> <span><%=name %></span>
				</div>
			</div>
		</div>
	</header>

	<div class="container">
		<div class="dashboard-header">
			<div>
				<h2>
					<i class="fas fa-hand-holding-heart"></i> Collect Plastics & Give
					Points
				</h2>
				<div class="location-badge" style="margin-top: 10px;">
					<i class="fas fa-map-marker-alt"></i> <span>Location: <%= session.getAttribute("location") != null ? session.getAttribute("location").toString() : "Not Set" %></span>
				</div>
			</div>
		</div>

		>

		<div class="table-container">
			<table>
				<thead>
					<tr>
						<th>ID</th>
						<th>Name</th>
						<th>Contact</th>
						<th>Location</th>
						<th>Address</th>
						<th>Plastic Image</th>
						<th>Status</th>
						<th>Uploaded Time</th>
						<th>Action</th>
					</tr>
				</thead>
				<tbody>
					<%
                Connection con = null;
                int totalCount = 0;
                int pendingCount = 0;
                int collectCount = 0;
                int rejectedCount = 0;

                try {
                    
                    String centerloc = session.getAttribute("location").toString();
                    con = Database.create();
                    String sql = "SELECT * FROM plastic_driven.upload_request WHERE location = ? ";           
                    PreparedStatement pstmt = con.prepareStatement(sql);
                    pstmt.setString(1, centerloc);
                    ResultSet rs = pstmt.executeQuery();

                    while (rs.next()) {
                        totalCount++;
                        String centeraction=rs.getString("center_actions");
                        String status = rs.getString(6);
                        String statusClass = "";

                        if ("pending".equals(status)) {
                            statusClass = "status-pending";
                            pendingCount++;
                        } else if ("collect".equals(status)) {
                            statusClass = "status-collect";
                            collectCount++;
                        } else if ("rejected".equals(status)) {
                            statusClass = "status-rejected";
                            rejectedCount++;
                        } else if ("accept".equals(status)) {
                            statusClass = "status-accept";
                            collectCount++;
                        }
                %>

					<tr>
						<td><strong><%= rs.getString(1) %></strong></td>
						<td><%= rs.getString(2) %></td>
						<td><%= rs.getString(3) %></td>
						<td><%= rs.getString(4) %></td>
						<td><%=rs.getString("address") %>
						<td><img src="asserts/<%= rs.getString(5) %>"
							class="plastic-image" alt="Plastic Waste"></td>
						<td><span class="status <%= statusClass %>"><%= status %></span></td>
						<td><%= rs.getString("created_at") %></td>
					<td>
    <div class="action-btns">

        <%
            String status1 = rs.getString("status");
            String points = rs.getString("points");
            String action = rs.getString("center_actions");
        %>

        <!-- ✅ Collect Button Logic -->
        <% if("accept".equals(status1)) { %>

            <% if("Collect".equals(action)) { %>
                <!-- 🔒 Already collected → Disabled button -->
                <button class="action-btn collect-btn" disabled 
                        style="opacity:0.6; cursor:not-allowed;">
                    <i class="fas fa-check"></i> Collected
                </button>
            <% } else { %>
                <!-- ✅ Not collected → Show active button -->
                <a href="centeractions.jsp?id=<%= rs.getString("id") %>&action=Collect">
                    <button class="action-btn collect-btn">
                        <i class="fas fa-check"></i> Collect
                    </button>
                </a>
            <% } %>

        <% } %>


        <!-- ✅ Give Points Logic -->
        <% if("".equals(points)) { %>
            <a href="creditpoints.jsp?id=<%= rs.getString("id") %>">
                <button class="action-btn points-btn">
                    <i class="fas fa-coins"></i> Give Points
                </button>
            </a>
        <% } %>


        <!-- ✅ No Action Case -->
        <% if(!"accept".equals(status1) && !"0".equals(points)) { %>
            <span class="no-action">No Action Required</span>
        <% } %>

    </div>
</td>

					</tr>

					<%
                    }
                } catch (Exception e) {
                %>
					<tr>
						<td colspan="7" class="no-data"><i
							class="fas fa-exclamation-triangle"></i>
							<h3>Error Loading Data</h3>
							<p><%= e.getMessage() %></p></td>
					</tr>
					<%
                }
                %>

					<% if (totalCount == 0) { %>
					<tr>
						<td colspan="7" class="no-data"><i class="fas fa-inbox"></i>
							<h3>No Collection Requests</h3>
							<p>There are currently no plastic collection requests in your
								area.</p></td>
					</tr>
					<% } %>
				</tbody>
			</table>
		</div>

		<footer>
			<p>EcoCycle Plastic Collection System &copy; 2025 | Sustainable
				Waste Management</p>
		</footer>
	</div>

	<script>
        // Update statistics cards with actual counts
        document.getElementById('totalCount').textContent = '<%= totalCount %>';
        document.getElementById('pendingCount').textContent = '<%= pendingCount %>';
        document.getElementById('collectCount').textContent = '<%= collectCount %>';
        document.getElementById('rejectedCount').textContent = '<%= rejectedCount %>';
        
        // Add interactive functionality
        document.addEventListener('DOMContentLoaded', function() {
            // Add animation to stat cards on load
            const statCards = document.querySelectorAll('.stat-card');
            statCards.forEach((card, index) => {
                card.style.animation = `fadeInUp 0.6s ease ${index * 0.1}s both`;
            });
            
            // Add confirmation for actions
            const actionButtons = document.querySelectorAll('.action-btn');
            actionButtons.forEach(button => {
                button.addEventListener('click', function(e) {
                    const action = this.querySelector('i').className.includes('fa-check') ? 'collect' : 'give points';
                    if (!confirm(`Are you sure you want to ${action} this plastic waste?`)) {
                        e.preventDefault();
                    }
                });
            });
        });
    </script>
</body>
</html>