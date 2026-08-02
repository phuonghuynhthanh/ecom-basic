package com.shopswp.domain.dto;

import com.shopswp.domain.OrderItem;
import com.shopswp.domain.Product;
import com.shopswp.domain.ProductReview;

public class PurchasedProductReviewView {
    private final Product product;
    private final OrderItem orderItem;
    private final ProductReview existingReview;
    private final boolean canReview;
    private final Double averageRating;
    private final String purchasedAt;

    public PurchasedProductReviewView(Product product,
                                      OrderItem orderItem,
                                      ProductReview existingReview,
                                      boolean canReview,
                                      Double averageRating,
                                      String purchasedAt) {
        this.product = product;
        this.orderItem = orderItem;
        this.existingReview = existingReview;
        this.canReview = canReview;
        this.averageRating = averageRating;
        this.purchasedAt = purchasedAt;
    }

    public Product getProduct() {
        return product;
    }

    public OrderItem getOrderItem() {
        return orderItem;
    }

    public ProductReview getExistingReview() {
        return existingReview;
    }

    public boolean isCanReview() {
        return canReview;
    }

    public Double getAverageRating() {
        return averageRating;
    }

    public String getPurchasedAt() {
        return purchasedAt;
    }
}
