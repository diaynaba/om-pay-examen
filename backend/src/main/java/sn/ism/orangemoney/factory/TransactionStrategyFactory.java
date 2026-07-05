package sn.ism.orangemoney.factory;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;
import sn.ism.orangemoney.entity.TransactionType;
import sn.ism.orangemoney.exception.BusinessException;
import sn.ism.orangemoney.strategy.PaymentStrategy;
import sn.ism.orangemoney.strategy.TransactionStrategy;
import sn.ism.orangemoney.strategy.TransferStrategy;

/**
 * Factory Pattern : produit la bonne stratégie (Transfert / Paiement)
 * en fonction du type d'opération demandé.
 */
@Component
@RequiredArgsConstructor
public class TransactionStrategyFactory {

    private final TransferStrategy transferStrategy;
    private final PaymentStrategy paymentStrategy;

    public TransactionStrategy getStrategy(TransactionType type) {
        return switch (type) {
            case TRANSFER -> transferStrategy;
            case PAYMENT -> paymentStrategy;
            default -> throw new BusinessException("Type de transaction inconnu");
        };
    }
}
