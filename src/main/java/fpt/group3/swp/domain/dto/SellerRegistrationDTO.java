package fpt.group3.swp.domain.dto;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

@Data
public class SellerRegistrationDTO {
    @NotBlank
    private String displayName;
    private String description;
    private String pickupAddress;
    private String returnAddress;
    private String contactPhone;
    private String bankCode;
    private String bankAccountNo;
    private String bankAccountName;
}