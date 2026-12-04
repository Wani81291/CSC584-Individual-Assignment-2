<%@page import="com.profile.model.ProfileBean"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>All Profile Saved</title>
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

        <div class="container">
            <h1>All set! Profile has been updated and saved.</h1>
            
            <%
            ProfileBean p = (ProfileBean) request.getAttribute("profile");
            if (p != null) {
            %>
            
            <table>
                <tr><th>Student ID</th><td><%= p.getStudentID() %></td></tr>
                <tr><th>Name</th><td><%= p.getName() %></td></tr>
                <tr><th>Programme</th><td><%= p.getProgramme() %></td></tr>
                <tr><th>Email</th><td><%= p.getEmail() %></td></tr>
                <tr><th>Hobbies</th><td><%= p.getHobbies() %></td></tr>
                <tr><th>Introduction</th><td><%= p.getIntroduction() %></td></tr>
            </table>
            
            <% } %>
            
            <a href="ProfileServlet" class="btn">View All Profile Records</a>
            <a href="index.html" class="btn btn-secondary">Add New Profile</a>
        </div>
    </body>
</html>