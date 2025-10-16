package com.t2404e.thijakataee.repository;

import com.t2404e.thijakataee.entity.PlayerIndex;
import java.util.List;

public interface PlayerIndexRepository {
    void insert(PlayerIndex pi);
    List<PlayerIndex> findByPlayerId(int playerId);
}
