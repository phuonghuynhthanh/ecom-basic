package fpt.group3.swp.reposirory;

import fpt.group3.swp.common.VerifyStatus;
import fpt.group3.swp.domain.Shop;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;

import java.util.List;
import java.util.Optional;

public interface ShopRepository extends JpaRepository<Shop, Long>, JpaSpecificationExecutor<Shop> {
    Optional<Shop> findByUser_Id(Long userId);
    boolean existsByUser_Id(Long userId);
    boolean existsByDisplayNameIgnoreCase(String displayName);
    List<Shop> findAllByVerifyStatus(VerifyStatus status);
    Optional<Shop> findByUser_EmailIgnoreCase(String email);

    Optional<Shop> findByDisplayName(String exampleShop);
}
