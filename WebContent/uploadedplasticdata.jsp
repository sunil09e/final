<%@page import="pastic.dbcon.Database"%>
<%@page import="java.sql.*"%>

<style>
body{
    font-family: 'Segoe UI', sans-serif;
    background: #f4f7fb;
}

.table-container{
    width: 95%;
    margin: 30px auto;
    background: #fff;
    padding: 25px;
    border-radius: 18px;
    box-shadow: 0 8px 25px rgba(0,0,0,0.08);
}

.table-title{
    font-size: 28px;
    font-weight: 700;
    color: #1e293b;
    margin-bottom: 20px;
    text-align: center;
}

table{
    width: 100%;
    border-collapse: collapse;
    overflow: hidden;
    border-radius: 14px;
}

thead{
    background: linear-gradient(135deg,#16a34a,#15803d);
    color: white;
}

thead th{
    padding: 16px;
    font-size: 15px;
    text-transform: uppercase;
    letter-spacing: .5px;
}

tbody tr{
    transition: 0.3s;
}

tbody tr:nth-child(even){
    background: #f8fafc;
}

tbody tr:hover{
    background: #dcfce7;
    transform: scale(1.01);
}

tbody td{
    padding: 14px;
    text-align: center;
    font-size: 15px;
    color: #334155;
    border-bottom: 1px solid #e2e8f0;
}

.badge{
    padding: 6px 12px;
    border-radius: 30px;
    font-size: 13px;
    font-weight: 600;
}

.kg{
    background: #dbeafe;
    color: #1d4ed8;
}

.points{
    background: #fef3c7;
    color: #b45309;
}

.center{
    background: #dcfce7;
    color: #166534;
}

.no-data{
    padding: 25px;
    font-size: 18px;
    color: #ef4444;
    font-weight: 600;
}

@media(max-width:900px){
    table{
        display:block;
        overflow-x:auto;
        white-space: nowrap;
    }
}
</style>

<div class="table-container">

<div class="table-title">
 Plastic Collection Report
</div>

<table>
    <thead>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Total KG</th>
            <th>Used KG</th>
            <th>Waste KG</th>
            <th>Used Plastics</th>
            <th>Others</th>
            <th>Points</th>
            <th>Center Name</th>
        </tr>
    </thead>

<tbody>

<%
Connection con = null;
PreparedStatement pstmt = null;
ResultSet rs = null;
String usermail = session.getAttribute("useremail").toString();
String username=session.getAttribute("username").toString();

try{
    con = Database.create();

    String sql = "SELECT * FROM upload_request WHERE name=?";
    pstmt = con.prepareStatement(sql);
    pstmt.setString(1, username);

    rs = pstmt.executeQuery();

    boolean found = false;

    while(rs.next()){
        found = true;
%>

<tr>
    <td><b>#<%=rs.getString("id")%></b></td>
    <td><%=rs.getString("name")%></td>

    <td>
        <span class="badge kg">
            <%=rs.getString("totalkg")%> KG
        </span>
    </td>

    <td>
        <span class="badge kg">
            <%=rs.getString("usedkg")%> KG
        </span>
    </td>

    <td>
        <span class="badge kg">
            <%=rs.getString("wastekg")%> KG
        </span>
    </td>

    <td>
        <span class="badge kg">
            <%=rs.getString("usedkgplstics")%> KG
        </span>
    </td>

    <td>
        <span class="badge kg">
            <%=rs.getString("usedkgothers")%> KG
        </span>
    </td>

    <td>
        <span class="badge points">
             <%=rs.getString("points")%>
        </span>
    </td>

    <td>
        <span class="badge center">
            <%=rs.getString("center_name")%>
        </span>
    </td>
</tr>

<%
    }

    if(!found){
%>

<tr>
    <td colspan="9" class="no-data">
        No Data Found
    </td>
</tr>

<%
    }

}catch(Exception e){
%>

<tr>
    <td colspan="9" class="no-data">
        <%=e.getMessage()%>
    </td>
</tr>

<%
}finally{
    if(rs!=null) rs.close();
    if(pstmt!=null) pstmt.close();
    if(con!=null) con.close();
}
%>

</tbody>
</table>

</div>
