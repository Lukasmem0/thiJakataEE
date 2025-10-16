package com.t2404e.thijakataee.repository.impl;


import com.t2404e.thijakataee.entity.IndexerEntity;
import com.t2404e.thijakataee.helper.MySqlHelper;
import com.t2404e.thijakataee.repository.IndexerRepository;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MySqlIndexerRepository implements IndexerRepository {
    private final MySqlHelper db;
    public MySqlIndexerRepository(MySqlHelper db) { this.db = db; }

    @Override
    public List<IndexerEntity> findAll() {
        String sql = "SELECT index_id, name, valueMin, valueMax FROM indexer ORDER BY index_id";
        List<IndexerEntity> list = new ArrayList<IndexerEntity>();
        try (Connection con = db.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                IndexerEntity i = new IndexerEntity();
                i.setIndexId(rs.getInt("index_id"));
                i.setName(rs.getString("name"));
                i.setValueMin(rs.getFloat("valueMin"));
                i.setValueMax(rs.getFloat("valueMax"));
                list.add(i);
            }
        } catch (SQLException e) {
            throw new RuntimeException("findAll indexer failed", e);
        }
        return list;
    }

    @Override
    public IndexerEntity findById(int indexId) {
        String sql = "SELECT index_id, name, valueMin, valueMax FROM indexer WHERE index_id=?";
        try (Connection con = db.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, indexId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    IndexerEntity i = new IndexerEntity();

                    i.setIndexId(rs.getInt("index_id"));
                    i.setName(rs.getString("name"));
                    i.setValueMin(rs.getFloat("valueMin"));
                    i.setValueMax(rs.getFloat("valueMax"));
                    return i;
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("find indexer by id failed", e);
        }
        return null;
    }
}
