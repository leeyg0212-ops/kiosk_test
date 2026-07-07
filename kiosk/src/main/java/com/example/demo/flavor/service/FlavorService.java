package com.example.demo.flavor.service;

import com.example.demo.flavor.dto.FlavorResponse;
import java.util.List;

public interface FlavorService {
    // 특정 매장(storeId)에서 현재 품절되지 않고 판매 중인 맛 목록 조회
    List<FlavorResponse> getAvailableFlavorsByStore(Long storeId);
}