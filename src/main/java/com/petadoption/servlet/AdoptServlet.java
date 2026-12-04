package com.petadoption.servlet;

import com.petadoption.dao.PetDAO;
import com.petadoption.util.DB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/adopt")
public class AdoptServlet extends HttpServlet {
    @Override protected void doGet(HttpServletRequest req,HttpServletResponse resp)
            throws ServletException,IOException {
        HttpSession s=req.getSession(false);
        if(s==null || s.getAttribute("userId")==null) {
            resp.sendRedirect(req.getContextPath()+"/login"); return;
        }
        try {
            long petId=Long.parseLong(req.getParameter("petId"));
            var pet=new PetDAO().findById(petId);
            if(pet==null || !pet.isAvailable()) { resp.sendError(404,"Pet is not available"); return; }
            req.setAttribute("pet",pet);
            req.getRequestDispatcher("/WEB-INF/views/adopt.jsp").forward(req,resp);
        } catch(NumberFormatException e) { resp.sendError(400,"Invalid pet id"); }
        catch(SQLException e) { throw new ServletException(e); }
    }
    @Override protected void doPost(HttpServletRequest req,HttpServletResponse resp)
            throws ServletException,IOException {
        HttpSession s=req.getSession(false);
        if(s==null || s.getAttribute("userId")==null) {
            resp.sendRedirect(req.getContextPath()+"/login"); return;
        }
        req.setCharacterEncoding("UTF-8");
        try {
            long petId=Long.parseLong(req.getParameter("petId"));
            long userId=(Long)s.getAttribute("userId");
            String phone=clean(req.getParameter("phone"));
            String address=clean(req.getParameter("address"));
            String reason=clean(req.getParameter("reason"));
            if(phone.isBlank() || address.isBlank() || reason.isBlank()) {
                req.setAttribute("error","Please fill in every field.");
                var pet=new PetDAO().findById(petId);
                req.setAttribute("pet",pet);
                req.getRequestDispatcher("/WEB-INF/views/adopt.jsp").forward(req,resp); return;
            }
            try(Connection c=DB.getConnection()) {
                c.setAutoCommit(false);
                try {
                    try(PreparedStatement check=c.prepareStatement("SELECT id FROM pets WHERE id=? AND available=TRUE FOR UPDATE")) {
                        check.setLong(1,petId);
                        try(ResultSet rs=check.executeQuery()) {
                            if(!rs.next()) { c.rollback(); resp.sendError(409,"This pet is no longer available."); return; }
                        }
                    }
                    try(PreparedStatement ps=c.prepareStatement(
                      "INSERT INTO adoption_requests(user_id,pet_id,phone,address,reason) VALUES(?,?,?,?,?)")) {
                        ps.setLong(1,userId); ps.setLong(2,petId); ps.setString(3,phone);
                        ps.setString(4,address); ps.setString(5,reason); ps.executeUpdate();
                    }
                    c.commit();
                } catch(SQLException e) { c.rollback(); throw e; }
            }
            resp.sendRedirect(req.getContextPath()+"/my-applications");
        } catch(NumberFormatException e) { resp.sendError(400,"Invalid pet id"); }
        catch(SQLException e) { throw new ServletException("Could not submit application.",e); }
    }
    private String clean(String s){return s==null?"":s.trim();}
}
