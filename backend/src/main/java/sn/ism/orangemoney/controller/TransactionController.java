package sn.ism.orangemoney.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;
import sn.ism.orangemoney.dto.TransactionDto;
import sn.ism.orangemoney.service.TransactionService;

import java.util.List;

@RestController
@RequestMapping("/api/transactions")
@RequiredArgsConstructor
public class TransactionController {

    private final TransactionService transactionService;

    @GetMapping
    public List<TransactionDto> getAll(@RequestParam(required = false) String phone) {
        if (phone != null && !phone.isBlank()) {
            return transactionService.getHistory(phone);
        }
        return transactionService.getAll();
    }
}
