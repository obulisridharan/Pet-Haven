package com.petadoption.dao;

import com.petadoption.model.Pet;
import com.petadoption.util.DB;
import java.sql.*;
import java.util.*;

public class PetDAO {
    public List<Pet> findAvailable() throws SQLException {
        String sql = "SELECT * FROM pets WHERE available=TRUE ORDER BY created_at DESC";
        List<Pet> pets = new ArrayList<>();
        try (Connection c=DB.getConnection(); PreparedStatement ps=c.prepareStatement(sql);
             ResultSet rs=ps.executeQuery()) {
            while(rs.next()) pets.add(map(rs));
        }
        return pets;
    }
    public Pet findById(long id) throws SQLException {
        try (Connection c=DB.getConnection();
             PreparedStatement ps=c.prepareStatement("SELECT * FROM pets WHERE id=?")) {
            ps.setLong(1,id);
            try(ResultSet rs=ps.executeQuery()){ return rs.next()?map(rs):null; }
        }
    }
    private Pet map(ResultSet rs) throws SQLException {
        return new Pet(rs.getLong("id"),rs.getString("name"),rs.getString("species"),
          rs.getString("breed"),rs.getInt("age_years"),rs.getString("description"),
          rs.getString("image_url"),rs.getBoolean("available"));
    }
}
