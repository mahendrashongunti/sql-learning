For a production-grade Java Spring Boot entity using Hibernate 6+ (Spring Boot 3+), map BIGINT to Long, TEXT to String, TIMESTAMPTZ to Instant, and NUMERIC to BigDecimal.
Using wrapper classes (Long instead of primitive long) ensures clean handling of null values before an entity is persisted, while Instant and BigDecimal prevent time zone bugs and floating-point precision loss.
## Recommended Data Type Mapping

| PostgreSQL Type | Java Production Type | Why Use It in Production? |
|---|---|---|
| BIGINT | java.lang.Long | Handles large auto-increment IDs safely and allows null before the database generates the ID. |
| TEXT | java.lang.String | Maps natively to PostgreSQL TEXT without imposing artificial VARCHAR(255) limits. |
| TIMESTAMPTZ | java.time.Instant | Represents an exact point on the UTC timeline, eliminating server/database time zone mismatches. (Alternative: OffsetDateTime if you must preserve the original offset). |
| NUMERIC(p, s) | java.math.BigDecimal | Guarantees exact decimal arithmetic for financial amounts, taxes, and measurements (never use Double or Float). |

## Production-Ready Spring Boot Entity Example
Here is how these types fit together in a clean JPA entity using Hibernate 6+ annotations:

import jakarta.persistence.*;import java.math.BigDecimal;import java.time.Instant;import org.hibernate.annotations.CreationTimestamp;

@Entity
@Table(name = "employees")public class Employee {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "employee_id", nullable = false, updatable = false)
    private Long id;

    @Column(name = "first_name", nullable = false, columnDefinition = "TEXT")
    private String firstName;

    @Column(name = "salary", nullable = false, precision = 10, scale = 2)
    private BigDecimal salary;

    @CreationTimestamp
    @Column(name = "created_at", nullable = false, updatable = false)
    private Instant createdAt;

    // Default constructor required by JPA
    protected Employee() {}

    // Getters and setters...
}

## Critical Production Caveats

* Always set precision and scale on BigDecimal: Define @Column(precision = 10, scale = 2) so your JPA schema validation (spring.jpa.hibernate.ddl-auto=validate) matches your database NUMERIC(10, 2) column.
* Force UTC in your JVM and JDBC URL: Configure your Spring Boot application to run in UTC (TimeZone.setDefault(TimeZone.getTimeZone("UTC"))) so Instant values serialize and deserialize consistently across different cloud environments.
* Avoid java.util.Date and LocalDateTime for TIMESTAMPTZ: java.util.Date is legacy and mutable, while LocalDateTime strips time zone context and can shift timestamps when moving between servers in different regions.

If you'd like, share:

* Your Spring Boot version (e.g., Spring Boot 2.x vs 3.x)
* Whether you use Lombok, Java Records, or Flyway/Liquibase

I can tailor the entity boilerplate and database migration scripts to match your exact stack.


