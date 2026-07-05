package sn.ism.orangemoney.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import sn.ism.orangemoney.dto.PaymentRequest;
import sn.ism.orangemoney.dto.TransactionDto;
import sn.ism.orangemoney.entity.TransactionType;
import sn.ism.orangemoney.factory.TransactionStrategyFactory;
import sn.ism.orangemoney.mapper.TransactionMapper;

@Service
@RequiredArgsConstructor
public class PaymentService {

    private final TransactionStrategyFactory strategyFactory;

    public TransactionDto pay(PaymentRequest request) {
        var transaction = strategyFactory.getStrategy(TransactionType.PAYMENT)
                .execute(request.getPayerPhone(), request.getMerchantCode(), request.getAmount());
        return TransactionMapper.toDto(transaction);
    }
}
