package fpt.group3.swp.domain;

import fpt.group3.swp.common.Status;
import jakarta.persistence.*;
import lombok.*;
import java.io.Serializable;
import java.time.LocalDate;
import java.util.*;

@Getter @Setter @NoArgsConstructor @AllArgsConstructor
@Entity @Table(name = "products")
public class Product implements Serializable {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "product_id")
    private long id;

    @ManyToOne(fetch = FetchType.LAZY)                  // sản phẩm thuộc 1 shop
    @JoinColumn(name = "shop_id", nullable = false)
    @ToString.Exclude
    private Shop shop;

    @Column(nullable = false)
    private String name;

    @Column(length = 5000)
    private String description = "";

    // Với single-variant: dùng price. Với multi-variant: chỉ dùng priceMin/priceMax
    private Double price;

    // Tự tính từ biến thể để hiển thị “x – y”
    private Double priceMin;
    private Double priceMax;

    @Column(name = "image_url")
    private String imageUrl; // ảnh đại diện (auto = imageUrls[0] nếu null)

    @ElementCollection
    @CollectionTable(name = "product_images", joinColumns = @JoinColumn(name = "product_id"))
    @Column(name = "url", length = 1000)
    @OrderColumn(name = "position")
    private List<String> imageUrls = new ArrayList<>();

    // Thuộc tính (specs) theo ngành hàng, linh hoạt
    @ElementCollection
    @CollectionTable(name = "product_attributes", joinColumns = @JoinColumn(name = "product_id"))
    @MapKeyColumn(name = "attr_key")
    @Column(name = "attr_value", length = 1000)
    private Map<String, String> attributes = new HashMap<>();

    @Column(name = "rating_avg", nullable = false)
    private double ratingAvg = 0d;

    @Enumerated(EnumType.STRING)
    private Status status = Status.ACTIVE;

    @Column(name = "deleted", nullable = false)
    private boolean isDeleted = false;

    private Boolean hasVariants = false;

    @Column(name = "created_at", nullable = false, updatable = false)
    private LocalDate createdAt;

    @Column(name = "updated_at")
    private LocalDate updatedAt;

    @PrePersist
    void prePersist() {
        if (createdAt == null) createdAt = LocalDate.now();
        if ((imageUrl == null || imageUrl.isBlank()) && imageUrls != null && !imageUrls.isEmpty()) {
            imageUrl = imageUrls.get(0);
        }
        if (priceMin == null) priceMin = price;
        if (priceMax == null) priceMax = price;
        if (status == null) status = Status.ACTIVE;
    }

    @PreUpdate
    void preUpdate() {
        updatedAt = LocalDate.now();
        if ((imageUrl == null || imageUrl.isBlank()) && imageUrls != null && !imageUrls.isEmpty()) {
            imageUrl = imageUrls.get(0);
        }
    }

    @ManyToMany
    @JoinTable(
            name = "products_categories",
            joinColumns = @JoinColumn(name = "product_id"),
            inverseJoinColumns = @JoinColumn(name = "category_id")
    )
    @ToString.Exclude
    private Set<Category> categories = new HashSet<>();

    // Nhóm option và biến thể (không kho)
    @OneToMany(mappedBy = "product", cascade = CascadeType.ALL, orphanRemoval = true)
    @ToString.Exclude
    private Set<ProductOptionGroup> optionGroups = new HashSet<>();

    @OneToMany(mappedBy = "product", cascade = CascadeType.ALL, orphanRemoval = true)
    @ToString.Exclude
    private Set<ProductVariant> variants = new HashSet<>();

    @OneToMany(mappedBy = "product")
    private Set<OrderItem> orderItems;
}
