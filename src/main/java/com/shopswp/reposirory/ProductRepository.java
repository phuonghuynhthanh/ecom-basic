package com.shopswp.reposirory;/* AnVo
    
    @author: Admin
    Date: 18/09/2025
    Time: 4:39 PM
    
    ProjectName: swp 
*/

import com.shopswp.common.Status;
import com.shopswp.domain.Product;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.stereotype.Repository;

import java.util.List;


@Repository
public interface ProductRepository extends JpaRepository<Product, Long>, JpaSpecificationExecutor<Product> {
    List<Product> findAllByShop_IdOrderByUpdatedAtDesc(Long shopId);
    List<Product> findAllByShop_IdAndDeletedFalseOrderByUpdatedAtDesc(Long shopId);
    Page<Product> findByStatusAndDeleted(Status status, boolean deleted, Pageable pageable);
}
