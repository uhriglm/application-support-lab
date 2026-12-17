# Incident 001 — Orders Stuck in Pending Despite Successful Payment

## Reported Issue

An investigation was initiated to identify orders that remained in `pending` status despite having a successful payment recorded.

## Investigation

Queried the `orders` and `users` tables using an INNER JOIN, filtering for orders where:

- `orders.status = 'pending'`
- `orders.payment_status = 'paid'`

## Findings

Two potentially inconsistent records were identified:

| Order ID | Customer | Order Status | Payment Status |
|---|---|---|---|
| 1002 | alice | pending | paid |
| 1010 | bob | pending | paid |

## Preliminary Assessment

The records indicate a possible discrepancy between payment confirmation and order processing.

Potential causes include background worker failures, queue delays, processing exceptions, or application integration issues.

## Recommended Next Steps

- Review application logs for the affected order IDs.
- Verify that background processing workers are operational.
- Investigate queued or failed processing jobs.
- Determine whether the issue affects additional orders.

## Conclusion

The SQL investigation successfully identified two potentially inconsistent orders. The underlying cause cannot be established from database records alone and requires further application-level investigation.

**Status:** Identified — root cause not yet determined.
