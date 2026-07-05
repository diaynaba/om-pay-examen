package sn.ism.orangemoney.dto;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

@Data
public class VerifyPinRequest {
    @NotBlank
    private String phone;
    @NotBlank
    private String pin;
}
