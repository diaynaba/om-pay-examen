package sn.ism.orangemoney.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import sn.ism.orangemoney.dto.TransactionDto;
import sn.ism.orangemoney.dto.TransferRequest;
import sn.ism.orangemoney.entity.TransactionType;
import sn.ism.orangemoney.factory.TransactionStrategyFactory;
import sn.ism.orangemoney.mapper.TransactionMapper;

@Service
@RequiredArgsConstructor
public class TransferService {

    private final TransactionStrategyFactory strategyFactory;

    public TransactionDto transfer(TransferRequest request) {
        var transaction = strategyFactory.getStrategy(TransactionType.TRANSFER)
                .execute(request.getSenderPhone(), request.getReceiverPhone(), request.getAmount());
        return TransactionMapper.toDto(transaction);
    }
}
