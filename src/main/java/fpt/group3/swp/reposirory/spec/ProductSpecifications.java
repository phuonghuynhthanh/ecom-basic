package fpt.group3.swp.reposirory.spec;

import fpt.group3.swp.common.Status;
import fpt.group3.swp.domain.Category;
import fpt.group3.swp.domain.Product;
import fpt.group3.swp.domain.ProductReview;
import jakarta.persistence.criteria.*;
import org.springframework.data.jpa.domain.Specification;

import java.util.List;

public class ProductSpecifications {

    public static Specification<Product> active() {
        return (root, query, cb) -> cb.and(
                cb.equal(root.get("status"), Status.ACTIVE),
                cb.isFalse(root.get("deleted")));
    }

    public static Specification<Product> keyword(String q) {
        if (q == null || q.isBlank())
            return null;
        String likeRaw = "%" + q.trim() + "%";
        return (root, query, cb) -> cb.or(
                cb.like(cb.coalesce(root.get("name"), ""), likeRaw),
                cb.like(cb.coalesce(root.get("description"), ""), likeRaw));
    }

    public static Specification<Product> inCategories(List<Long> categoryIds) {
        if (categoryIds == null || categoryIds.isEmpty())
            return null;
        return (root, query, cb) -> {
            query.distinct(true);
            Join<Product, Category> cat = root.join("categories", JoinType.INNER);
            CriteriaBuilder.In<Long> inClause = cb.in(cat.get("id"));
            for (Long id : categoryIds) {
                inClause.value(id);
            }
            return inClause;
        };
    }

    public static Specification<Product> priceBetween(Double min, Double max) {
        if (min == null && max == null)
            return null;
        return (root, query, cb) -> {
            Expression<Double> priceMin = cb.coalesce(root.get("priceMin"), root.get("price"));
            Expression<Double> priceMax = cb.coalesce(root.get("priceMax"), root.get("price"));
            Predicate p = cb.conjunction();
            if (min != null) {
                p = cb.and(p, cb.greaterThanOrEqualTo(priceMax, min));
            }
            if (max != null) {
                p = cb.and(p, cb.lessThanOrEqualTo(priceMin, max));
            }
            return p;
        };
    }

    public static Specification<Product> ratingAtLeast(Integer minRating, boolean includeUnrated) {
        if (minRating == null || minRating <= 0)
            return null;
        return (root, query, cb) -> {
            // average rating
            Subquery<Double> avgSub = query.subquery(Double.class);
            Root<ProductReview> pr1 = avgSub.from(ProductReview.class);
            avgSub.select(cb.avg(pr1.get("rating")));
            avgSub.where(
                    cb.equal(pr1.get("product"), root),
                    cb.isFalse(pr1.get("isDeleted")),
                    cb.isTrue(pr1.get("isVisible"))
            );

            // review count
            Subquery<Long> cntSub = query.subquery(Long.class);
            Root<ProductReview> pr2 = cntSub.from(ProductReview.class);
            cntSub.select(cb.count(pr2));
            cntSub.where(
                    cb.equal(pr2.get("product"), root),
                    cb.isFalse(pr2.get("isDeleted")),
                    cb.isTrue(pr2.get("isVisible"))
            );

            return cb.or(
                    cb.greaterThanOrEqualTo(avgSub, minRating.doubleValue()),
                    includeUnrated ? cb.equal(cntSub, 0L) : cb.disjunction()
            );
        };
    }
}
