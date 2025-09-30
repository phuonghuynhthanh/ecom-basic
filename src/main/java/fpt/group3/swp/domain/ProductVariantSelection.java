//package fpt.group3.swp.domain;
//
//import jakarta.persistence.*;
//import lombok.Getter;
//import lombok.Setter;
//
//@Getter @Setter
//@Entity
//@Table(name="product_variant_selections",
//       uniqueConstraints = @UniqueConstraint(name="uk_variant_group", columnNames={"variant_id","group_id"}))
//public class ProductVariantSelection {
//    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
//    private Long id;
//
//    @ManyToOne(fetch=FetchType.LAZY) @JoinColumn(name="variant_id", nullable=false)
//    private ProductVariant variant;
//
//    @ManyToOne(fetch=FetchType.LAZY) @JoinColumn(name="group_id", nullable=false)
//    private ProductOptionGroup group;
//
//    @ManyToOne(fetch=FetchType.LAZY) @JoinColumn(name="value_id", nullable=false)
//    private ProductOptionValue value;
//}
