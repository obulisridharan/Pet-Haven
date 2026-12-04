package com.petadoption.servlet;

import com.petadoption.util.DB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/admin/pets")
public class PetManagementServlet extends HttpServlet {

    private boolean isAdmin(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        return session != null
                && "ADMIN".equals(session.getAttribute("userRole"));
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (!isAdmin(req)) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN,
                    "Administrator access required.");
            return;
        }

        List<Map<String, Object>> pets = new ArrayList<>();

        String sql = "SELECT id, name, species, breed, age_years, "
                   + "description, image_url, available "
                   + "FROM pets ORDER BY created_at DESC";

        try (Connection c = DB.getConnection();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Map<String, Object> pet = new HashMap<>();
                pet.put("id", rs.getLong("id"));
                pet.put("name", rs.getString("name"));
                pet.put("species", rs.getString("species"));
                pet.put("breed", rs.getString("breed"));
                pet.put("age_years", rs.getInt("age_years"));
                pet.put("description", rs.getString("description"));
                pet.put("image_url", rs.getString("image_url"));
                pet.put("available", rs.getBoolean("available"));
                pets.add(pet);
            }

            req.setAttribute("pets", pets);
            req.getRequestDispatcher("/WEB-INF/views/manage-pets.jsp")
                    .forward(req, resp);

        } catch (SQLException e) {
            throw new ServletException("Could not load pets.", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (!isAdmin(req)) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN,
                    "Administrator access required.");
            return;
        }

        req.setCharacterEncoding("UTF-8");

        String action = req.getParameter("action");

        try (Connection c = DB.getConnection()) {

            if ("add".equals(action)) {
                String name = req.getParameter("name");
                String species = req.getParameter("species");
                String breed = req.getParameter("breed");
                String ageText = req.getParameter("age_years");
                String description = req.getParameter("description");
                String imageUrl = req.getParameter("image_url");

                if (name == null || name.isBlank()
                        || species == null || species.isBlank()) {
                    resp.sendError(HttpServletResponse.SC_BAD_REQUEST,
                            "Pet name and species are required.");
                    return;
                }

                int age = parseAge(ageText);

                String sql = "INSERT INTO pets "
                        + "(name, species, breed, age_years, description, "
                        + "image_url, available) VALUES (?, ?, ?, ?, ?, ?, TRUE)";

                try (PreparedStatement ps = c.prepareStatement(sql)) {
                    ps.setString(1, name.trim());
                    ps.setString(2, species.trim());
                    ps.setString(3, blankToNull(breed));
                    ps.setInt(4, age);
                    ps.setString(5, blankToNull(description));
                    ps.setString(6, blankToNull(imageUrl));
                    ps.executeUpdate();
                }

            } else if ("edit".equals(action)) {
                long id = parseId(req.getParameter("id"));

                String name = req.getParameter("name");
                String species = req.getParameter("species");
                String breed = req.getParameter("breed");
                String description = req.getParameter("description");
                String imageUrl = req.getParameter("image_url");

                if (name == null || name.isBlank()
                        || species == null || species.isBlank()) {
                    resp.sendError(HttpServletResponse.SC_BAD_REQUEST,
                            "Pet name and species are required.");
                    return;
                }

                int age = parseAge(req.getParameter("age_years"));

                String sql = "UPDATE pets SET name=?, species=?, breed=?, "
                        + "age_years=?, description=?, image_url=? WHERE id=?";

                try (PreparedStatement ps = c.prepareStatement(sql)) {
                    ps.setString(1, name.trim());
                    ps.setString(2, species.trim());
                    ps.setString(3, blankToNull(breed));
                    ps.setInt(4, age);
                    ps.setString(5, blankToNull(description));
                    ps.setString(6, blankToNull(imageUrl));
                    ps.setLong(7, id);

                    if (ps.executeUpdate() == 0) {
                        resp.sendError(HttpServletResponse.SC_NOT_FOUND,
                                "Pet not found.");
                        return;
                    }
                }

            } else if ("availability".equals(action)) {
                long id = parseId(req.getParameter("id"));
                String availableText = req.getParameter("available");

                if (!"true".equals(availableText)
                        && !"false".equals(availableText)) {
                    resp.sendError(HttpServletResponse.SC_BAD_REQUEST,
                            "Invalid availability value.");
                    return;
                }

                String sql = "UPDATE pets SET available=? WHERE id=?";

                try (PreparedStatement ps = c.prepareStatement(sql)) {
                    ps.setBoolean(1, Boolean.parseBoolean(availableText));
                    ps.setLong(2, id);

                    if (ps.executeUpdate() == 0) {
                        resp.sendError(HttpServletResponse.SC_NOT_FOUND,
                                "Pet not found.");
                        return;
                    }
                }

            } else if ("delete".equals(action)) {
                long id = parseId(req.getParameter("id"));

                String sql = "DELETE FROM pets WHERE id=?";

                try (PreparedStatement ps = c.prepareStatement(sql)) {
                    ps.setLong(1, id);

                    if (ps.executeUpdate() == 0) {
                        resp.sendError(HttpServletResponse.SC_NOT_FOUND,
                                "Pet not found.");
                        return;
                    }
                }

            } else {
                resp.sendError(HttpServletResponse.SC_BAD_REQUEST,
                        "Invalid pet management action.");
                return;
            }

            resp.sendRedirect(req.getContextPath()
                    + "/admin/pets?success=1");

        } catch (NumberFormatException e) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid pet ID or age.");
        } catch (SQLException e) {
            throw new ServletException(
                    "Could not update pets. Check the database and existing adoption records.",
                    e);
        }
    }

    private int parseAge(String value) {
        int age = Integer.parseInt(value == null || value.isBlank()
                ? "0" : value.trim());

        if (age < 0 || age > 100) {
            throw new NumberFormatException("Invalid age");
        }

        return age;
    }

    private long parseId(String value) {
        long id = Long.parseLong(value == null ? "" : value.trim());

        if (id <= 0) {
            throw new NumberFormatException("Invalid ID");
        }

        return id;
    }

    private String blankToNull(String value) {
        return value == null || value.isBlank() ? null : value.trim();
    }
}
