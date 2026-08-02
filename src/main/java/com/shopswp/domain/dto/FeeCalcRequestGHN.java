// com/shopswp/domain/dto/FeeCalcRequestGHN.java
package com.shopswp.domain.dto;

import lombok.Getter;
import lombok.Setter;

import java.util.List;

@Getter @Setter
public class FeeCalcRequestGHN {
    private List<Long> shopIds;

    private List<Long> cartDetailIds;

    private Long productId;

    private Integer toDistrictId;
    private String toWardCode;
}
