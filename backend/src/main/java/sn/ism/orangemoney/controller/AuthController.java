package sn.ism.orangemoney.controller;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;
import sn.ism.orangemoney.dto.AuthResponse;
import sn.ism.orangemoney.dto.LoginRequest;
import sn.ism.orangemoney.dto.VerifyPinRequest;
import sn.ism.orangemoney.service.AuthService;

@RestController
@RequestMapping("/api/auth")
@RequiredArgsConstructor
public class AuthController {

    private final AuthService authService;

    @PostMapping("/login")
    public AuthResponse login(@Valid @RequestBody LoginRequest request) {
        return authService.login(request.getPhone());
    }

    @PostMapping("/verify-pin")
    public AuthResponse verifyPin(@Valid @RequestBody VerifyPinRequest request) {
        return authService.verifyPin(request.getPhone(), request.getPin());
    }
}
