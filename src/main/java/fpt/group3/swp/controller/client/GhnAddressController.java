//package fpt.group3.swp.controller.client;
//
//import lombok.RequiredArgsConstructor;
//import org.springframework.beans.factory.annotation.Value;
//import org.springframework.http.HttpEntity;
//import org.springframework.http.HttpHeaders;
//import org.springframework.http.HttpMethod;
//import org.springframework.http.ResponseEntity;
//import org.springframework.web.bind.annotation.GetMapping;
//import org.springframework.web.bind.annotation.RequestMapping;
//import org.springframework.web.bind.annotation.RequestParam;
//import org.springframework.web.bind.annotation.RestController;
//import org.springframework.web.client.RestTemplate;
//
//import java.util.List;
//import java.util.Map;
//
//@RestController
//@RequestMapping("/shipping/ghn")
//@RequiredArgsConstructor
//public class GhnAddressController {
//    private final RestTemplate restTemplate = new RestTemplate();
//
//    @Value("${ghn.base-url}") private String baseUrl;
//    @Value("${ghn.token}") private String token;
//
//    @GetMapping("/provinces")
//    public List<Map<String,Object>> getProvinces() {
//        HttpHeaders h = new HttpHeaders();
//        h.set("Token", token);
//        HttpEntity<Void> req = new HttpEntity<>(h);
//        ResponseEntity<Map> res = restTemplate.exchange(
//            baseUrl + "/master-data/province", HttpMethod.GET, req, Map.class);
//        return (List<Map<String,Object>>) res.getBody().get("data");
//    }
//
//    @GetMapping("/districts")
//    public List<Map<String,Object>> getDistricts(@RequestParam("provinceId") int provinceId) {
//        HttpHeaders h = new HttpHeaders();
//        h.set("Token", token);
//        HttpEntity<Void> req = new HttpEntity<>(h);
//        ResponseEntity<Map> res = restTemplate.exchange(
//            baseUrl + "/master-data/district?province_id=" + provinceId, HttpMethod.GET, req, Map.class);
//        return (List<Map<String,Object>>) res.getBody().get("data");
//    }
//
//    @GetMapping("/wards")
//    public List<Map<String,Object>> getWards(@RequestParam("districtId") int districtId) {
//        HttpHeaders h = new HttpHeaders();
//        h.set("Token", token);
//        HttpEntity<Void> req = new HttpEntity<>(h);
//        ResponseEntity<Map> res = restTemplate.exchange(
//            baseUrl + "/master-data/ward?district_id=" + districtId, HttpMethod.GET, req, Map.class);
//        return (List<Map<String,Object>>) res.getBody().get("data");
//    }
//}
