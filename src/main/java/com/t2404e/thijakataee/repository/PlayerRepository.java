package com.t2404e.thijakataee.repository;

import com.t2404e.thijakataee.entity.Player;
import java.util.List;

public interface PlayerRepository {
    Player insert(Player p);
    void update(Player p);
    boolean delete(int playerId);
    Player findById(int playerId);
    List<Player> findAll();
}