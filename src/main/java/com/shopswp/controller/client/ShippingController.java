// com/shopswp/controller/client/ShippingController.java
package com.shopswp.controller.client;

import com.shopswp.domain.dto.FeeCalcRequestGHN;
import com.shopswp.domain.dto.FeeCalcResponse;
import com.shopswp.service.GhnMasterDataClient;
import com.shopswp.service.GhnShippingService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/shipping/ghn")
@RequiredArgsConstructor
public class ShippingController {
    private final GhnMasterDataClient ghnClient;
    private final GhnShippingService ghnShippingService;

    @GetMapping("/provinces")
    public List<Map<String, Object>> provinces() { return ghnClient.getProvinces(); }

    @GetMapping("/districts")
    public List<Map<String, Object>> districts(@RequestParam Integer provinceId) {
        return ghnClient.getDistricts(provinceId);
    }

    @GetMapping("/wards")
    public List<Map<String, Object>> wards(@RequestParam Integer districtId) {
        return ghnClient.getWards(districtId);
    }

    @PostMapping("/fee")
    public FeeCalcResponse calcFee(@RequestBody FeeCalcRequestGHN req) {
        return ghnShippingService.calcFeeFromFixedOrigin(req);
    }
}
