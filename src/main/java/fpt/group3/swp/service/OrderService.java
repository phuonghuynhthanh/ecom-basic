package fpt.group3.swp.service;

import fpt.group3.swp.common.OrderItemStatus;
import fpt.group3.swp.common.OrderStatus;
import fpt.group3.swp.common.PaymentMethod;
import fpt.group3.swp.domain.*;
import fpt.group3.swp.reposirory.CartDetailRepo;
import fpt.group3.swp.reposirory.OrderItemRepository;
import fpt.group3.swp.reposirory.OrderRepo;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.*;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class OrderService {
    private final OrderRepo orderRepo;
    private final OrderItemRepository orderItemRepo;
    private final CartDetailRepo cartDetailRepo;
    private final ShippingService shippingService;

    @Transactional
    public Order createFromCartSelection(
            User user,
            List<Long> selectedCartDetailIds,
            PaymentMethod payment,
            String rName, String rPhone,
            String rAddr, String rProv, String rDist, String rWard
    ) {
        List<CartDetail> lines = cartDetailRepo.findAllById(selectedCartDetailIds);
        if (lines.isEmpty()) throw new IllegalArgumentException("Không có sản phẩm hợp lệ.");

        Order order = new Order();
        order.setUser(user);
        order.setPaymentMethod(payment);
        order.setOrderStatus(payment == PaymentMethod.COD
                ? OrderStatus.PENDING_CONFIRM
                : OrderStatus.PENDING_PAYMENT);

        order.setReceiverName(rName);
        order.setReceiverPhone(rPhone);
        order.setReceiverAddress(rAddr);
        order.setReceiverProvince(rProv);
        order.setReceiverDistrict(rDist);
        order.setReceiverWard(rWard);

        order.setItemsTotal(0);
        order.setShippingFee(0);
        order.setTotalAmount(0);
        order = orderRepo.save(order);

        // Group theo shop
        Map<Shop, List<CartDetail>> byShop = lines.stream()
                .collect(Collectors.groupingBy(cd -> cd.getProduct().getShop(),
                        LinkedHashMap::new, Collectors.toList()));

        int itemsTotal = 0;
        int shippingTotal = 0;
        Set<OrderItem> orderItems = new HashSet<>();

        for (var entry : byShop.entrySet()) {
            Shop shop = entry.getKey();
            List<CartDetail> shopLines = entry.getValue();

            int shopItemsCount = shopLines.stream().mapToInt(CartDetail::getQuantity).sum();
            int shopShip = shippingService.calcShopShippingFee(shopItemsCount);
            shippingTotal += shopShip;

            for (CartDetail cd : shopLines) {
                int unit = (int) Math.round(cd.getPrice());
                int total = unit * cd.getQuantity();

                OrderItem oi = new OrderItem();
                oi.setOrder(order); // quan trọng
                oi.setShop(shop);
                oi.setProduct(cd.getProduct());
                oi.setQuantity(cd.getQuantity());
                oi.setUnitPrice(unit);
                oi.setTotalPrice(total);
                oi.setStatus(OrderItemStatus.PENDING);

                orderItems.add(oi);
                itemsTotal += total;
            }
        }

        order.setItemsTotal(itemsTotal);
        order.setShippingFee(shippingTotal);
        order.setTotalAmount(itemsTotal + shippingTotal);
        order.setOrderItems(orderItems);

// Chỉ cần 1 lần save
        Order saved = orderRepo.save(order);

// Xoá cart
        cartDetailRepo.deleteAll(lines);

        return saved;

    }

    public Order getById(Long id) {
        return orderRepo.findById(id).orElseThrow();
    }
    @Transactional
    public void markPaid(Long orderId) {
        Order o = orderRepo.findById(orderId).orElseThrow();
        o.setOrderStatus(OrderStatus.PAID);
        orderRepo.save(o);
        // TODO: xóa giỏ ở đây (sau khi thanh toán thành công)
    }

    @Transactional
    public void markFailed(Long orderId) {
        orderRepo.findById(orderId).ifPresent(o -> {
            o.setOrderStatus(OrderStatus.CANCELED);
            orderRepo.save(o);
        });
    }
}
