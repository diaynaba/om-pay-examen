package sn.ism.orangemoney.controller;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;
import sn.ism.orangemoney.dto.PaymentRequest;
import sn.ism.orangemoney.dto.TransactionDto;
import sn.ism.orangemoney.service.PaymentService;

@RestController
@RequestMapping("/api/payments")
@RequiredArgsConstructor
public class PaymentController {

    private final PaymentService paymentService;

    @PostMapping
    public TransactionDto pay(@Valid @RequestBody PaymentRequest request) {
        return paymentService.pay(request);
    }
}
