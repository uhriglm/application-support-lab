# Incident 003 — Orders Referencing Missing Users

## Reported Issue

An investigation was conducted to identify orders referencing customer records that no longer exist or were never created.

## Investigation

Used a LEFT JOIN between `orders` and `users`, filtering for records where the matching user ID was NULL.

This approach identifies orders without a corresponding customer record.

## Findings

No orphaned orders were identified.

All existing orders had a corresponding user record.

## Preliminary Assessment

The absence of orphaned records is consistent with the foreign-key constraint defined in the database schema.

SQLite foreign-key enforcement helps prevent invalid references during INSERT and UPDATE operations when enabled.

However, existing violations may still be present in databases populated before enforcement was enabled, or imported from external sources.

## Recommended Next Steps

- Verify that foreign-key enforcement is enabled on application database connections.
- Run `PRAGMA foreign_key_check` to identify existing violations.
- Investigate database imports and legacy records if inconsistencies are discovered.

## Conclusion

The investigation found no orphaned order records.

The database's foreign-key constraint provides referential integrity protection, while the investigation query provides an additional way to detect existing inconsistencies.

**Status:** Completed — no orphaned records found.
