package com.petadoption.servlet;

import com.petadoption.util.DB;
import org.mindrot.jbcrypt.BCrypt;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    @Override protected void doGet(HttpServletRequest req,HttpServletResponse resp)
            throws ServletException,IOException {
        req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req,resp);
    }
    @Override protected void doPost(HttpServletRequest req,HttpServletResponse resp)
            throws ServletException,IOException {
        req.setCharacterEncoding("UTF-8");
        String email=req.getParameter("email");
        String password=req.getParameter("password");
        String sql="SELECT id,full_name,email,password_hash,role FROM users WHERE email=?";
        try(Connection c=DB.getConnection(); PreparedStatement ps=c.prepareStatement(sql)) {
            ps.setString(1,email==null?"":email.trim().toLowerCase());
            try(ResultSet rs=ps.executeQuery()) {
                if(rs.next() && password!=null && BCrypt.checkpw(password,rs.getString("password_hash"))) {
                    HttpSession session=req.getSession(true);
                    session.setAttribute("userId",rs.getLong("id"));
                    session.setAttribute("userName",rs.getString("full_name"));
                    session.setAttribute("userRole",rs.getString("role"));
                    resp.sendRedirect(req.getContextPath()+"/");
                } else {
                    req.setAttribute("error","Invalid email or password.");
                    doGet(req,resp);
                }
            }
        } catch(SQLException e) {
            throw new ServletException("Login failed. Check database settings.",e);
        }
    }
}
