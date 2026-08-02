package com.shopswp.reposirory;

import java.util.Optional;

import com.shopswp.domain.Cart;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CartRepo extends JpaRepository<Cart, Long> {
    Optional<Cart> findByUser_Id(Long userId);
}
