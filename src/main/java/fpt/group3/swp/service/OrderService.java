package fpt.group3.swp.service;

import fpt.group3.swp.common.OrderItemStatus;
import fpt.group3.swp.common.OrderStatus;
import fpt.group3.swp.common.PaymentMethod;
import fpt.group3.swp.domain.*;
import fpt.group3.swp.reposirory.CartDetailRepo;
import fpt.group3.swp.reposirory.OrderItemRepository;
import fpt.group3.swp.reposirory.OrderRepo;
// --- NEW: thêm 2 repo dưới để hỗ trợ Mua Ngay ---
import fpt.group3.swp.reposirory.ProductRepository;
import fpt.group3.swp.reposirory.ProductVariantRepository;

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
    private final ProductRepository productRepo;
    private final ProductVariantRepository variantRepo;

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
                oi.setOrder(order);
                oi.setShop(shop);
                oi.setProduct(cd.getProduct());
                // Nếu OrderItem của bạn có field variant, có thể set thêm ở đây:
                // oi.setVariant(cd.getVariant());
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

    // ============== NEW: MUA NGAY (không qua giỏ) ==============
    @Transactional
    public Order createFromDirectItem(
            User user,
            Long productId,
            Long variantId,   // có thể null
            int qty,
            PaymentMethod payment,
            String rName, String rPhone,
            String rAddr, String rProv, String rDist, String rWard
    ) {
        if (qty <= 0) qty = 1;

        Product product = productRepo.findById(productId).orElseThrow();
        ProductVariant variant = null;
        if (variantId != null) {
            variant = variantRepo.findById(variantId).orElseThrow();
            if (!variant.getProduct().getId().equals(product.getId())) {
                throw new IllegalArgumentException("Biến thể không thuộc sản phẩm.");
            }
        }

        // Xác định đơn giá theo variant (nếu có) hoặc theo product
        double basePrice = (variant != null && variant.getPrice() != null)
                ? variant.getPrice()
                : product.getPrice();
        int unit = (int) Math.round(basePrice);
        int lineTotal = unit * qty;

        // Chuẩn bị order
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

        // Tính phí ship cho shop của sản phẩm
        Shop shop = product.getShop();
        int shopShip = shippingService.calcShopShippingFee(qty);

        // Tạo order item
        OrderItem oi = new OrderItem();
        oi.setOrder(order);
        oi.setShop(shop);
        oi.setProduct(product);
        // Nếu entity OrderItem của bạn có thuộc tính variant, bỏ comment dòng dưới:
        // oi.setVariant(variant);
        oi.setQuantity(qty);
        oi.setUnitPrice(unit);
        oi.setTotalPrice(lineTotal);
        oi.setStatus(OrderItemStatus.PENDING);

        Set<OrderItem> orderItems = new HashSet<>();
        orderItems.add(oi);

        order.setItemsTotal(lineTotal);
        order.setShippingFee(shopShip);
        order.setTotalAmount(lineTotal + shopShip);
        order.setOrderItems(orderItems);

        // Save toàn bộ
        return orderRepo.save(order);
    }
    // ===========================================================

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
