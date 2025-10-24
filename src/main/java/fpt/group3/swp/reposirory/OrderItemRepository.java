package fpt.group3.swp.reposirory;

import fpt.group3.swp.common.OrderStatus;
import fpt.group3.swp.domain.OrderItem;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface OrderItemRepository extends JpaRepository<OrderItem, Long> {

    List<OrderItem> findAllByOrder_User_IdAndOrder_OrderStatus(Long userId, OrderStatus status);

    List<OrderItem> findAllByOrder_User_IdAndProduct_IdAndOrder_OrderStatus(Long userId,
                                                                           Long productId,
                                                                           OrderStatus status);
}
