package com.funfit.dao;

import com.funfit.model.Participant;
import com.funfit.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ParticipantDAO {

    public boolean addParticipant(Participant participant) {
        String sql = "INSERT INTO participants (name, phone, email, bid) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, participant.getName());
            stmt.setString(2, participant.getPhone());
            stmt.setString(3, participant.getEmail());
            stmt.setInt(4, participant.getBid());
            
            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<Participant> getAllParticipants() {
        List<Participant> participants = new ArrayList<>();
        // Join with batches table to get the batch name as well
        String sql = "SELECT p.pid, p.name, p.phone, p.email, p.bid, b.name AS batchName " +
                     "FROM participants p LEFT JOIN batches b ON p.bid = b.bid";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                Participant p = new Participant(
                        rs.getInt("pid"),
                        rs.getString("name"),
                        rs.getString("phone"),
                        rs.getString("email"),
                        rs.getInt("bid")
                );
                p.setBatchName(rs.getString("batchName"));
                participants.add(p);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return participants;
    }
}
