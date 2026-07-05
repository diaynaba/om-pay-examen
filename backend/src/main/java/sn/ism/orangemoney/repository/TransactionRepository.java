package sn.ism.orangemoney.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import sn.ism.orangemoney.entity.Transaction;

import java.util.List;

public interface TransactionRepository extends JpaRepository<Transaction, Long> {
    List<Transaction> findBySenderOrReceiverOrderByCreatedAtDesc(String sender, String receiver);
}
