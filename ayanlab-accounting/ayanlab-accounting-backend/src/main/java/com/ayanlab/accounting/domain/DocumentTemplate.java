package com.ayanlab.accounting.domain;

import jakarta.persistence.*;
import java.time.Instant;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/** Fatura veya teklif şablonu: belge başlığı, üst/alt not ve vergi dökümü ayarı. */
@Entity
@Table(name = "document_template")
@Getter
@Setter
@NoArgsConstructor
public class DocumentTemplate {

    public static final String INVOICE = "INVOICE";
    public static final String QUOTE = "QUOTE";

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "doc_type", nullable = false, length = 10)
    private String docType;

    @Column(nullable = false, length = 120)
    private String name;

    @Column(name = "document_title", nullable = false, length = 120)
    private String documentTitle;

    @Column(name = "header_note", length = 500)
    private String headerNote;

    @Column(name = "footer_note", length = 500)
    private String footerNote;

    @Column(name = "show_tax_breakdown", nullable = false)
    private boolean showTaxBreakdown = true;

    @Column(name = "is_default", nullable = false)
    private boolean defaultTemplate;

    @Column(name = "created_at", nullable = false)
    private Instant createdAt = Instant.now();
}
