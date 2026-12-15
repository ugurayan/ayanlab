package com.ayanlab.crm.backend.domain;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/** Product category, created from the product form or the Settings lookups. */
@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_product_category")
public class ProductCategory extends CrmBaseEntity {

    @Column(nullable = false, length = 120)
    private String name;
}
