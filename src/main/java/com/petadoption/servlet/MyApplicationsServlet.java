package com.petadoption.servlet;

import com.petadoption.util.DB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/my-applications")
public class MyApplicationsServlet extends HttpServlet {
    @Override protected void doGet(HttpServletRequest req,HttpServletResponse resp)
            throws ServletException,IOException {
        HttpSession s=req.getSession(false);
        if(s==null || s.getAttribute("userId")==null) {
            resp.sendRedirect(req.getContextPath()+"/login"); return;
        }
        String sql="SELECT ar.id,p.name AS pet_name,ar.status,ar.created_at FROM adoption_requests ar JOIN pets p ON p.id=ar.pet_id WHERE ar.user_id=? ORDER BY ar.created_at DESC";
        List<Map<String,Object>> rows=new ArrayList<>();
        try(Connection c=DB.getConnection(); PreparedStatement ps=c.prepareStatement(sql)) {
            ps.setLong(1,(Long)s.getAttribute("userId"));
            try(ResultSet rs=ps.executeQuery()) {
                while(rs.next()) {
                    Map<String,Object> row=new HashMap<>();
                    row.put("id",rs.getLong("id")); row.put("petName",rs.getString("pet_name"));
                    row.put("status",rs.getString("status")); row.put("createdAt",rs.getTimestamp("created_at"));
                    rows.add(row);
                }
            }
            req.setAttribute("applications",rows);
            req.getRequestDispatcher("/WEB-INF/views/applications.jsp").forward(req,resp);
        } catch(SQLException e) { throw new ServletException("Could not load applications.",e); }
    }
}
