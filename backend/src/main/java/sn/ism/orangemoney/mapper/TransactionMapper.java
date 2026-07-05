package sn.ism.orangemoney.mapper;

import sn.ism.orangemoney.dto.TransactionDto;
import sn.ism.orangemoney.entity.Transaction;

public class TransactionMapper {
    public static TransactionDto toDto(Transaction tx) {
        return TransactionDto.builder()
                .id(tx.getId())
                .type(tx.getType().name())
                .sender(tx.getSender())
                .receiver(tx.getReceiver())
                .amount(tx.getAmount())
                .createdAt(tx.getCreatedAt())
                .build();
    }
}
