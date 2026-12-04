package com.petadoption.servlet;

import com.petadoption.util.DB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
    private boolean isAdmin(HttpServletRequest req) {
        HttpSession s=req.getSession(false);
        return s!=null && "ADMIN".equals(s.getAttribute("userRole"));
    }
    @Override protected void doGet(HttpServletRequest req,HttpServletResponse resp)
            throws ServletException,IOException {
        if(!isAdmin(req)){resp.sendError(403,"Administrator access required");return;}
        List<Map<String,Object>> rows=new ArrayList<>();
        String sql="SELECT ar.id, u.full_name, u.email, p.name AS pet_name, ar.phone, ar.address, ar.reason, ar.status, ar.created_at FROM adoption_requests ar JOIN users u ON u.id=ar.user_id JOIN pets p ON p.id=ar.pet_id ORDER BY ar.created_at DESC";
        try(Connection c=DB.getConnection();PreparedStatement ps=c.prepareStatement(sql);ResultSet rs=ps.executeQuery()){
            while(rs.next()){
                Map<String,Object> r=new HashMap<>();
                for(String k:new String[]{"id","full_name","email","pet_name","phone","address","reason","status","created_at"}) r.put(k,rs.getObject(k));
                rows.add(r);
            }
            req.setAttribute("requests",rows);
            req.getRequestDispatcher("/WEB-INF/views/admin.jsp").forward(req,resp);
        }catch(SQLException e){throw new ServletException("Could not load admin page.",e);}
    }
    @Override protected void doPost(HttpServletRequest req,HttpServletResponse resp)throws ServletException,IOException{
        if(!isAdmin(req)){resp.sendError(403,"Administrator access required");return;}
        String status=req.getParameter("status");
        if(!List.of("PENDING","APPROVED","REJECTED").contains(status)){resp.sendError(400,"Invalid status");return;}
        try(Connection c=DB.getConnection();PreparedStatement ps=c.prepareStatement("UPDATE adoption_requests SET status=? WHERE id=?")){
            ps.setString(1,status);ps.setLong(2,Long.parseLong(req.getParameter("requestId")));ps.executeUpdate();
            resp.sendRedirect(req.getContextPath()+"/admin");
        }catch(SQLException|NumberFormatException e){throw new ServletException("Could not update request.",e);}
    }
}
