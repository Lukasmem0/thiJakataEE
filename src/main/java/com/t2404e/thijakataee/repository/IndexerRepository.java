package com.t2404e.thijakataee.repository;

import com.t2404e.thijakataee.entity.IndexerEntity;
import java.util.List;

public interface IndexerRepository {
    List<IndexerEntity> findAll();
    IndexerEntity findById(int indexId);
}