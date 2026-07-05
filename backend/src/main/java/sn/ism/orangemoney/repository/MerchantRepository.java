package sn.ism.orangemoney.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import sn.ism.orangemoney.entity.Merchant;

import java.util.Optional;

public interface MerchantRepository extends JpaRepository<Merchant, Long> {
    Optional<Merchant> findByMerchantCode(String merchantCode);
}
