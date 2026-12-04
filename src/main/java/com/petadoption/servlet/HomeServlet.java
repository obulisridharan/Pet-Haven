package com.petadoption.servlet;

import com.petadoption.dao.PetDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/")
public class HomeServlet extends HttpServlet {
    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            req.setAttribute("pets", new PetDAO().findAvailable());
            req.getRequestDispatcher("/WEB-INF/views/home.jsp").forward(req,resp);
        } catch (Exception e) {
            throw new ServletException("Could not load pets. Check database settings.",e);
        }
    }
}
