In a logistics domain where shipments, drivers, and hubs cross time zones, you should standardize your backend and database around Instant (pure UTC), and require your frontend to send ISO-8601 strings with an explicit offset or Z (e.g., 2026-11-30T12:50:00Z or 2026-11-30T18:20:00+05:30).
The bugs you saw happen because developers mix up an exact moment in history (when an event actually occurred) with local wall-clock time (what the clock on a warehouse wall says).

## 1. Which Java Time Type to Use (And When)

| Java Type                     | What It Represents                                                                                  | Logistics Use Case                                                                                                                                    |
| ----------------------------- | --------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------- |
| Instant (Recommended Default) | An exact point on the global UTC timeline (Z). No time zone or offset attached.                     | 95% of your columns: created_at, picked_up_at, gps_ping_time, delivered_at, eta.                                                                      |
| OffsetDateTime                | A moment in time plus the specific offset (+05:30, -04:00) where it happened.                       | Only when auditing/legal compliance requires knowing the exact local offset the driver's device was in at that moment.                                |
| ZonedDateTime                 | A moment + full region rules (Asia/Kolkata, America/New_York) including Daylight Saving Time (DST). | Never store directly in a single DB column (PostgreSQL drops the zone name and converts to UTC anyway). Use in Java memory for route scheduling math. |
| LocalDateTime                 | Just a date and time (2026-11-30 14:00), completely blind to time zones.                            | Avoid for events. Only use for fixed local rules like "Warehouse opens at 08:00 local time" paired with a separate zone_id column ("Asia/Kolkata").   |

---

## 2. What the Frontend Must Send (And How Spring Handles Both)

Your frontend should always send ISO-8601 formatted strings that include either Z (UTC) or a numerical offset (+05:30). Never let the frontend send a bare string without an offset like "2026-11-30T12:50:00".

- Valid Frontend Payloads:
- "2026-11-30T07:20:00Z" (UTC)
  - "2026-11-30T12:50:00+05:30" (IST / Offset)

The Best Part: If your Spring Boot DTO uses Instant, Jackson (Spring's JSON parser) automatically accepts both Z and +05:30 formats from the frontend and normalizes both to exact UTC!

// 1. DTO (Receives either "...Z" or "...+05:30" from Frontend)public record ShipmentEventRequest(
Long shipmentId,
Instant eventTimestamp // Jackson automatically converts +05:30 -> UTC Instant!
) {}
// 2. Entity (Saves clean UTC into PostgreSQL TIMESTAMPTZ)
@Entity
@Table(name = "shipment_events")public class ShipmentEvent {
@Id
@GeneratedValue(strategy = GenerationType.IDENTITY)
private Long id;

    @Column(name = "event_timestamp", nullable = false)
    private Instant eventTimestamp;

}

---

## 3. Why Time Mismatch Bugs Happen & How to Eliminate Them

To prevent silent hour-shifting bugs across servers, databases, and APIs, enforce this 3-layer UTC rule:

1.  Database Layer (TIMESTAMPTZ): PostgreSQL stores TIMESTAMPTZ internally as UTC microseconds. Never use TIMESTAMP (without time zone) for logistics events.
2.  Backend Layer (Instant + JVM UTC): Lock your Spring Boot application to UTC on startup so Hibernate never applies the server's local clock during JDBC reads/writes:

@PostConstructpublic void init() {
TimeZone.setDefault(TimeZone.getTimeZone("UTC"));
}

(Also add spring.jpa.properties.hibernate.jdbc.time_zone=UTC in application.yml). 3. Frontend Display Layer: Your backend always returns Instant (which serializes as "2026-11-30T07:20:00Z"). The frontend (browser/mobile app) then converts that UTC string into the viewer's local time zone or the destination hub's time zone (using libraries like date-fns-tz or Luxon).

## Handling Legacy Partners That Send Time Without Offsets

In logistics, third-party carrier webhooks or older scanners sometimes send bare timestamps without Z or +05:30.

- Never guess. Store the hub/facility's IANA time zone ID in your database (e.g., hub_timezone = 'Asia/Kolkata').
- Convert their bare LocalDateTime into an Instant at the API boundary before saving:

LocalDateTime rawScanTime = LocalDateTime.parse("2026-11-30T12:50:00");
ZoneId hubZone = ZoneId.of("Asia/Kolkata");
Instant normalizedUtc = rawScanTime.atZone(hubZone).toInstant();

If you're dealing with a specific bug right now, let me know:

- Where the shift happens (saving to Postgres, returning JSON to UI, or third-party carrier APIs)
- How you handle scheduled delivery windows (e.g., "Deliver between 9 AM and 5 PM local hub time")

I can show you the exact Java + Postgres pattern to handle that scenario cleanly.
