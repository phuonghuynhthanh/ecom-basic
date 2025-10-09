// fpt/group3/swp/config/GhnProperties.java
package fpt.group3.swp.config;

import lombok.Getter;
import lombok.Setter;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

@Getter @Setter
@Component
@ConfigurationProperties(prefix = "ghn")
public class GhnProperties {
    /** https://online-gateway.ghn.vn/shiip/public-api hoặc https://dev-online-gateway.ghn.vn/shiip/public-api */
    private String baseUrl;

    /** Token đúng theo môi trường baseUrl */
    private String token;

    /** ShopId thuộc token & đã khai báo Pickup Address trên GHN Portal */
    private Integer shopId;

    /** Kho cố định (không dùng DB) */
    private Integer fixedFromDistrictId;
    private String  fixedFromWardCode;
}
