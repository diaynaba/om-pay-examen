package sn.ism.orangemoney.strategy;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;
import sn.ism.orangemoney.entity.Merchant;
import sn.ism.orangemoney.entity.Transaction;
import sn.ism.orangemoney.entity.TransactionType;
import sn.ism.orangemoney.entity.User;
import sn.ism.orangemoney.exception.BusinessException;
import sn.ism.orangemoney.repository.MerchantRepository;
import sn.ism.orangemoney.repository.TransactionRepository;
import sn.ism.orangemoney.repository.UserRepository;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Component
@RequiredArgsConstructor
public class PaymentStrategy implements TransactionStrategy {

    private final UserRepository userRepository;
    private final MerchantRepository merchantRepository;
    private final TransactionRepository transactionRepository;

    @Override
    public Transaction execute(String payerPhone, String merchantCode, BigDecimal amount) {
        User payer = userRepository.findByPhone(payerPhone)
                .orElseThrow(() -> new BusinessException("Utilisateur introuvable"));
        Merchant merchant = merchantRepository.findByMerchantCode(merchantCode)
                .orElseThrow(() -> new BusinessException("Marchand introuvable"));

        if (payer.getBalance().compareTo(amount) < 0) {
            throw new BusinessException("Solde insuffisant");
        }

        payer.setBalance(payer.getBalance().subtract(amount));
        userRepository.save(payer);

        Transaction transaction = Transaction.builder()
                .type(TransactionType.PAYMENT)
                .sender(payerPhone)
                .receiver(merchant.getMerchantCode())
                .amount(amount)
                .createdAt(LocalDateTime.now())
                .build();

        return transactionRepository.save(transaction);
    }
}
