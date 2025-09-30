//package fpt.group3.swp.domain;
//
//import jakarta.persistence.*;
//import lombok.Getter;
//import lombok.Setter;
//
//@Getter @Setter
//@Entity
//@Table(name = "product_option_values",
//       uniqueConstraints = @UniqueConstraint(name="uk_option_value_per_group",
//         columnNames = {"group_id","value"}))
//public class ProductOptionValue {
//    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
//    private Long id;
//
//    @ManyToOne(fetch=FetchType.LAZY) @JoinColumn(name="group_id", nullable=false)
//    private ProductOptionGroup group;
//
//    @Column(nullable=false, length=100)     // "Đỏ", "Xanh"; "S","M"
//    private String value;
//
//    private Integer position = 0;
//}
