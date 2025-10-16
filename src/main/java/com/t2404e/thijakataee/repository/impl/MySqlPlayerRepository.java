package com.t2404e.thijakataee.repository.impl;

import com.t2404e.thijakataee.entity.Player;
import com.t2404e.thijakataee.helper.MySqlHelper;
import com.t2404e.thijakataee.repository.PlayerRepository;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MySqlPlayerRepository implements PlayerRepository {
    private final MySqlHelper db;
    public MySqlPlayerRepository(MySqlHelper db) { this.db = db; }

    @Override
    public Player insert(Player p) {
        String sql = "INSERT INTO player (name, full_name, age, index_id) VALUES (?,?,?,?)";
        try (Connection con = db.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, p.getName());
            ps.setString(2, p.getFullName());
            ps.setString(3, p.getAge());
            ps.setInt(4, p.getIndexId());
            ps.executeUpdate();
            try (ResultSet keys = ps.getGeneratedKeys()) {
                if (keys.next()) p.setPlayerId(keys.getInt(1));
            }
            return findById(p.getPlayerId());
        } catch (SQLException e) {
            throw new RuntimeException("insert player failed", e);
        }
    }

    @Override
    public void update(Player p) {
        String sql = "UPDATE player SET name=?, full_name=?, age=?, index_id=? WHERE player_id=?";
        try (Connection con = db.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, p.getName());
            ps.setString(2, p.getFullName());
            ps.setString(3, p.getAge());
            ps.setInt(4, p.getIndexId());
            ps.setInt(5, p.getPlayerId());
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("update player failed", e);
        }
    }

    @Override
    public boolean delete(int playerId) {
        String sql = "DELETE FROM player WHERE player_id=?";
        try (Connection con = db.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, playerId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new RuntimeException("delete player failed", e);
        }
    }

    @Override
    public Player findById(int playerId) {
        String sql =
                "SELECT p.player_id, p.name, p.full_name, p.age, p.index_id, i.name AS index_name " +
                        "FROM player p INNER JOIN indexer i ON p.index_id = i.index_id " +
                        "WHERE p.player_id = ?";
        try (Connection con = db.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, playerId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Player p = new Player();
                    p.setPlayerId(rs.getInt("player_id"));
                    p.setName(rs.getString("name"));
                    p.setFullName(rs.getString("full_name"));
                    p.setAge(rs.getString("age"));
                    p.setIndexId(rs.getInt("index_id"));
                    p.setIndexName(rs.getString("index_name"));
                    return p;
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("find player by id failed", e);
        }
        return null;
    }

    @Override
    public List<Player> findAll() {
        String sql =
                "SELECT p.player_id, p.name, p.full_name, p.age, p.index_id, i.name AS index_name " +
                        "FROM player p INNER JOIN indexer i ON p.index_id = i.index_id " +
                        "ORDER BY p.player_id DESC";
        List<Player> list = new ArrayList<Player>();
        try (Connection con = db.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Player p = new Player();
                p.setPlayerId(rs.getInt("player_id"));
                p.setName(rs.getString("name"));
                p.setFullName(rs.getString("full_name"));
                p.setAge(rs.getString("age"));
                p.setIndexId(rs.getInt("index_id"));
                p.setIndexName(rs.getString("index_name"));
                list.add(p);
            }
        } catch (SQLException e) {
            throw new RuntimeException("find all players failed", e);
        }
        return list;
    }
}
