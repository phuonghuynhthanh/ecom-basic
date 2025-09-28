package fpt.group3.swp.domain;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

import java.util.HashSet;
import java.util.Set;

@Getter @Setter
@Entity
@Table(name="product_variants")
public class ProductVariant {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch=FetchType.LAZY) @JoinColumn(name="product_id", nullable=false)
    private Product product;

    // giá riêng cho biến thể (nếu null => rơi về product.price)
    private Double price;

    // ảnh riêng (VD: ảnh màu Đỏ)
    private String imageUrl;

    // Lưu tổ hợp lựa chọn (1 value / 1 group)
    @OneToMany(mappedBy="variant", cascade=CascadeType.ALL, orphanRemoval = true)
    private Set<ProductVariantSelection> selections = new HashSet<>();
}
