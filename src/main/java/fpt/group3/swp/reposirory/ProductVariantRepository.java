package fpt.group3.swp.reposirory;

import fpt.group3.swp.domain.ProductVariant;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.List;

public interface ProductVariantRepository extends JpaRepository<ProductVariant, Long> {
    @Query("""
        select distinct v
        from ProductVariant v
        left join fetch v.selections s
        left join fetch s.group g
        left join fetch s.value val
        where v.product.id = :productId
    """)
    List<ProductVariant> findAllByProductIdWithSelections(Long productId);
}