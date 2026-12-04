<%@page import="java.util.List"%>
<%@page import="com.profile.model.ProfileBean"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>All Saved Student Profiles</title>
        <link rel="stylesheet" href="style.css">
    </head>
    
    <body>
        <div class="navbar">
            <span style="color:white; font-size:18px; font-weight:bold;">CSC584 Profile System</span>
            <div>
                <a href="index.html">Add Profile</a>
                <a href="ProfileServlet">View All Profiles</a>
            </div>
        </div>

        <div class="container" style="max-width: 1050px;">
            <h1>All Registered Student Profile Records</h1>

            <form action="ProfileServlet" method="GET" class="search-bar">
                <input type="text" name="search" placeholder="Search by Student ID or Name..." 
                       value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>">
                <button type="submit" class="btn">Search</button>
                <a href="ProfileServlet" class="btn btn-secondary">Reset</a>
            </form>

            <table>
                <thead>
                    <tr>
                        <th>Student ID</th>
                        <th>Name</th>
                        <th>Programme</th>
                        <th>Email</th>
                        <th>Hobbies</th>
                        <th>Introduction</th>
                        <th>Action</th>
                    </tr>
                </thead>
            
                <tbody>
                    <%
                        List<ProfileBean> list = (List<ProfileBean>) request.getAttribute("profiles");
                        if (list != null && !list.isEmpty()) {
                            for (ProfileBean p : list) {
                    %>
                    <tr>
                        <td><%= p.getStudentID() %></td>
                        <td><%= p.getName() %></td>
                        <td><%= p.getProgramme() %></td>
                        <td><%= p.getEmail() %></td>
                        <td><%= p.getHobbies() %></td>
                        <td><%= p.getIntroduction() %></td>
                        <td>
                            <a href="ProfileServlet?action=delete&studentID=<%= p.getStudentID() %>" 
                               class="btn btn-danger"
                               onclick="return confirm('Delete this profile?');">Delete</a>
                        </td>
                    </tr>
                    <%
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="7" style="text-align:center; color:#64748b;">No student profiles found.</td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </body>
</html>