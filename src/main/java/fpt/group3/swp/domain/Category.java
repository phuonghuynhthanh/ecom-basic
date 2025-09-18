package fpt.group3.swp.domain;/* AnVo
    
    @author: Admin
    Date: 18/09/2025
    Time: 3:28 PM
    
    ProjectName: swp 
*/

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.List;
import java.util.Set;

@Entity
@Table(name = "categories")
@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
public class Category {

    @Id
    @Column(name = "category_id")
    private long id;

    private String name;

    @Column(name = "parent_id")
    private int parentId;

    @ManyToMany(mappedBy = "categories")
    private Set<Product> products;
}
