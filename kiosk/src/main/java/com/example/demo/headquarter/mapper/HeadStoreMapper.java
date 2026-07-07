package com.example.demo.headquarter.mapper;

import com.example.demo.headquarter.dto.store.HeadStoreResponse;
import com.example.demo.headquarter.dto.store.HeadStoreUpdateRequest;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface HeadStoreMapper {

    List<HeadStoreResponse> findAllStores();

    HeadStoreResponse findStoreById(@Param("storeId") Integer storeId);

    int updateStore(HeadStoreUpdateRequest request);
}