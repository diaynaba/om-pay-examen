package sn.ism.orangemoney.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import sn.ism.orangemoney.dto.TransactionDto;
import sn.ism.orangemoney.mapper.TransactionMapper;
import sn.ism.orangemoney.repository.TransactionRepository;

import java.util.List;

@Service
@RequiredArgsConstructor
public class TransactionService {

    private final TransactionRepository transactionRepository;

    public List<TransactionDto> getHistory(String phone) {
        return transactionRepository.findBySenderOrReceiverOrderByCreatedAtDesc(phone, phone)
                .stream()
                .map(TransactionMapper::toDto)
                .toList();
    }

    public List<TransactionDto> getAll() {
        return transactionRepository.findAll()
                .stream()
                .map(TransactionMapper::toDto)
                .toList();
    }
}
