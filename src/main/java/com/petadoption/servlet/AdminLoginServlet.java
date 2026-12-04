package com.petadoption.servlet;

import com.petadoption.util.DB;
import org.mindrot.jbcrypt.BCrypt;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/admin-login")
public class AdminLoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.getRequestDispatcher("/WEB-INF/views/admin-login.jsp")
           .forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        String sql = "SELECT id, full_name, password_hash, role "
                   + "FROM users WHERE email = ?";

        try (Connection c = DB.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setString(
                1,
                email == null ? "" : email.trim().toLowerCase()
            );

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    String role = rs.getString("role");
                    String passwordHash = rs.getString("password_hash");

                    if ("ADMIN".equals(role)
                            && password != null
                            && passwordHash != null
                            && BCrypt.checkpw(password, passwordHash)) {

                        HttpSession session = req.getSession(true);

                        session.setAttribute("userId", rs.getLong("id"));
                        session.setAttribute("userName",
                                             rs.getString("full_name"));
                        session.setAttribute("userRole", "ADMIN");

                        resp.sendRedirect(req.getContextPath() + "/admin");
                        return;
                    }
                }

                req.setAttribute(
                    "error",
                    "Invalid admin email or password."
                );

                doGet(req, resp);
            }

        } catch (SQLException e) {
            throw new ServletException(
                "Admin login failed. Check database settings.", e
            );
        }
    }
}
