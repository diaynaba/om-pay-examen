package sn.ism.orangemoney.strategy;

import sn.ism.orangemoney.entity.Transaction;

/**
 * Strategy Pattern : chaque type d'opération (Transfert, Paiement)
 * implémente sa propre logique métier.
 */
public interface TransactionStrategy {
    Transaction execute(String senderPhone, String receiverIdentifier, java.math.BigDecimal amount);
}
