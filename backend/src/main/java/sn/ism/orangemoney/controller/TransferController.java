package sn.ism.orangemoney.controller;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;
import sn.ism.orangemoney.dto.TransactionDto;
import sn.ism.orangemoney.dto.TransferRequest;
import sn.ism.orangemoney.service.TransferService;

@RestController
@RequestMapping("/api/transfers")
@RequiredArgsConstructor
public class TransferController {

    private final TransferService transferService;

    @PostMapping
    public TransactionDto transfer(@Valid @RequestBody TransferRequest request) {
        return transferService.transfer(request);
    }
}
