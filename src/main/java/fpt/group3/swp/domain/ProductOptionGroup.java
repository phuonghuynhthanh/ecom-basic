//package fpt.group3.swp.domain;
//
//import jakarta.persistence.*;
//import lombok.*;
//import java.util.*;
//
//@Getter @Setter
//@Entity
//@Table(name = "product_option_groups",
//       uniqueConstraints = @UniqueConstraint(name="uk_option_group_name_per_product",
//         columnNames = {"product_id","name"}))
//public class ProductOptionGroup {
//    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
//    private Long id;
//
//    @ManyToOne(fetch=FetchType.LAZY) @JoinColumn(name="product_id", nullable=false)
//    private Product product;
//
//    @Column(nullable=false, length=100)     // "Màu", "Size"
//    private String name;
//
//    private Integer position = 0;
//
//    @OneToMany(mappedBy="group", cascade=CascadeType.ALL, orphanRemoval = true)
//    private Set<ProductOptionValue> values = new HashSet<>();
//}
//
