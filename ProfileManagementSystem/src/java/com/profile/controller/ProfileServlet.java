package com.profile.controller;

import com.profile.model.ProfileBean;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet (name = "ProfileServlet", urlPatterns = {"/ProfileServlet"})
public class ProfileServlet extends HttpServlet {
    private final String DB_URL = "jdbc:derby://localhost:1527/StudentProfilesDB";
    private final String DB_USER = "app";
    private final String DB_PASS = "app";
   
    private Connection getConnection() throws SQLException, ClassNotFoundException {
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        return DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        String keyword = request.getParameter("search");

        try (Connection conn = getConnection()) {

            if ("delete".equals(action)) {
                String deleteID = request.getParameter("studentID");
                String delSql = "DELETE FROM Profile WHERE studentID = ?";
                try (PreparedStatement ps = conn.prepareStatement(delSql)) {
                    ps.setString(1, deleteID);
                    ps.executeUpdate();
                }
            }

            List<ProfileBean> profileList = new ArrayList<>();
            String sql;
            PreparedStatement ps;

            if (keyword != null && !keyword.trim().isEmpty()) {
                sql = "SELECT * FROM Profile WHERE LOWER(studentID) LIKE ? OR LOWER(name) LIKE ?";
                ps = conn.prepareStatement(sql);
                String pattern = "%" + keyword.trim().toLowerCase() + "%";
                ps.setString(1, pattern);
                ps.setString(2, pattern);
            } else {
                sql = "SELECT * FROM Profile";
                ps = conn.prepareStatement(sql);
            }

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                ProfileBean bean = new ProfileBean(
                    rs.getString("studentID"),
                    rs.getString("name"),
                    rs.getString("programme"),
                    rs.getString("email"),
                    rs.getString("hobbies"),
                    rs.getString("introduction")
                );
                profileList.add(bean);
            }

            request.setAttribute("profiles", profileList);
            request.getRequestDispatcher("viewProfiles.jsp").forward(request, response);

        } catch (Exception e) {
            throw new ServletException("Database error: " + e.getMessage(), e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        ProfileBean profile = new ProfileBean();
        profile.setStudentID(request.getParameter("studentID"));
        profile.setName(request.getParameter("name"));
        profile.setProgramme(request.getParameter("programme"));
        profile.setEmail(request.getParameter("email"));
        profile.setHobbies(request.getParameter("hobbies"));
        profile.setIntroduction(request.getParameter("introduction"));

        String sql = "INSERT INTO Profile (studentID, name, programme, email, hobbies, introduction) VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, profile.getStudentID());
            ps.setString(2, profile.getName());
            ps.setString(3, profile.getProgramme());
            ps.setString(4, profile.getEmail());
            ps.setString(5, profile.getHobbies());
            ps.setString(6, profile.getIntroduction());
            ps.executeUpdate();

            request.setAttribute("profile", profile);
            request.getRequestDispatcher("profile.jsp").forward(request, response);
        
            
        } catch (SQLException e) {
            if ("23505".equals(e.getSQLState())) {
                response.sendRedirect("index.html?error=duplicate&id=" + profile.getStudentID());
            } else {
                response.sendRedirect("index.html?error=failed");
            }
        } catch (Exception e) {
            response.sendRedirect("index.html?error=failed");
        }
    }
}