package com.petadoption.servlet;

import com.petadoption.util.DB;
import org.mindrot.jbcrypt.BCrypt;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    @Override protected void doGet(HttpServletRequest req,HttpServletResponse resp)
            throws ServletException,IOException {
        req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req,resp);
    }
    @Override protected void doPost(HttpServletRequest req,HttpServletResponse resp)
            throws ServletException,IOException {
        req.setCharacterEncoding("UTF-8");
        String name=trim(req.getParameter("fullName"));
        String email=trim(req.getParameter("email")).toLowerCase();
        String password=req.getParameter("password");
        if(name.isBlank() || email.isBlank() || password==null || password.length()<8) {
            req.setAttribute("error","Enter your name and email; password must be at least 8 characters.");
            doGet(req,resp); return;
        }
        try(Connection c=DB.getConnection();
            PreparedStatement ps=c.prepareStatement(
              "INSERT INTO users(full_name,email,password_hash) VALUES(?,?,?)")) {
            ps.setString(1,name); ps.setString(2,email);
            ps.setString(3,BCrypt.hashpw(password,BCrypt.gensalt()));
            ps.executeUpdate();
            resp.sendRedirect(req.getContextPath()+"/login?registered=1");
        } catch(SQLIntegrityConstraintViolationException e) {
            req.setAttribute("error","That email is already registered.");
            doGet(req,resp);
        } catch(SQLException e) {
            throw new ServletException("Registration failed. Check database settings.",e);
        }
    }
    private String trim(String s){return s==null?"":s.trim();}
}
