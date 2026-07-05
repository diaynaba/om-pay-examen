package sn.ism.orangemoney.strategy;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;
import sn.ism.orangemoney.entity.Transaction;
import sn.ism.orangemoney.entity.TransactionType;
import sn.ism.orangemoney.entity.User;
import sn.ism.orangemoney.exception.BusinessException;
import sn.ism.orangemoney.repository.TransactionRepository;
import sn.ism.orangemoney.repository.UserRepository;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Component
@RequiredArgsConstructor
public class TransferStrategy implements TransactionStrategy {

    private final UserRepository userRepository;
    private final TransactionRepository transactionRepository;

    @Override
    public Transaction execute(String senderPhone, String receiverPhone, BigDecimal amount) {
        User sender = userRepository.findByPhone(senderPhone)
                .orElseThrow(() -> new BusinessException("Expéditeur introuvable"));
        User receiver = userRepository.findByPhone(receiverPhone)
                .orElseThrow(() -> new BusinessException("Destinataire introuvable"));

        if (sender.getBalance().compareTo(amount) < 0) {
            throw new BusinessException("Solde insuffisant");
        }

        sender.setBalance(sender.getBalance().subtract(amount));
        receiver.setBalance(receiver.getBalance().add(amount));

        userRepository.save(sender);
        userRepository.save(receiver);

        Transaction transaction = Transaction.builder()
                .type(TransactionType.TRANSFER)
                .sender(senderPhone)
                .receiver(receiverPhone)
                .amount(amount)
                .createdAt(LocalDateTime.now())
                .build();

        return transactionRepository.save(transaction);
    }
}
