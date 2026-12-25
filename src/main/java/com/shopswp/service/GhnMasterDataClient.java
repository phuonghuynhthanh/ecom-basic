// com/shopswp/service/GhnMasterDataClient.java
package com.shopswp.service;

import com.shopswp.config.GhnProperties;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import java.util.List;
import java.util.Map;

@Slf4j
@Service
@RequiredArgsConstructor
public class GhnMasterDataClient {

    private final GhnProperties props;
    private final RestTemplate restTemplate;

    // Địa chỉ mẫu để chạy thử khi chưa có token GHN.
    private static final List<Map<String, Object>> PROVINCES = List.of(
            Map.of("ProvinceID", 201, "ProvinceName", "Hà Nội"),
            Map.of("ProvinceID", 202, "ProvinceName", "Hồ Chí Minh"),
            Map.of("ProvinceID", 203, "ProvinceName", "Đà Nẵng"));
    private static final Map<Integer, List<Map<String, Object>>> DISTRICTS = Map.of(
            201, List.of(Map.of("DistrictID", 1485, "DistrictName", "Quận Cầu Giấy")),
            202, List.of(Map.of("DistrictID", 1461, "DistrictName", "Quận Gò Vấp")),
            203, List.of(Map.of("DistrictID", 1526, "DistrictName", "Quận Hải Châu")));
    private static final Map<Integer, List<Map<String, Object>>> WARDS = Map.of(
            1485, List.of(Map.of("WardCode", "MAU-1", "WardName", "Phường Dịch Vọng")),
            1461, List.of(Map.of("WardCode", "MAU-2", "WardName", "Phường 4")),
            1526, List.of(Map.of("WardCode", "MAU-3", "WardName", "Phường Hải Châu 1")));

    private HttpEntity<Void> headers() {
        HttpHeaders h = new HttpHeaders();
        h.set("Token", props.getToken());
        return new HttpEntity<>(h);
    }

    public List<Map<String, Object>> getProvinces() {
        if (!props.isConfigured()) return PROVINCES;
        ResponseEntity<Map> res = restTemplate.exchange(
                props.getBaseUrl() + "/master-data/province",
                HttpMethod.GET, headers(), Map.class
        );
        return (List<Map<String, Object>>) res.getBody().get("data");
    }

    public List<Map<String, Object>> getDistricts(Integer provinceId) {
        if (!props.isConfigured()) return DISTRICTS.getOrDefault(provinceId, List.of());
        ResponseEntity<Map> res = restTemplate.exchange(
                props.getBaseUrl() + "/master-data/district?province_id=" + provinceId,
                HttpMethod.GET, headers(), Map.class
        );
        return (List<Map<String, Object>>) res.getBody().get("data");
    }

    public List<Map<String, Object>> getWards(Integer districtId) {
        if (!props.isConfigured()) return WARDS.getOrDefault(districtId, List.of());
        ResponseEntity<Map> res = restTemplate.exchange(
                props.getBaseUrl() + "/master-data/ward?district_id=" + districtId,
                HttpMethod.GET, headers(), Map.class
        );
        return (List<Map<String, Object>>) res.getBody().get("data");
    }
}
