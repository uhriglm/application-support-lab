# Incident 002 — Payment Status Breakdown

## Reported Issue

The finance/operations team requested an overview of transaction outcomes and their associated monetary values.

## Investigation

Queried the `orders` table, grouping records by `payment_status` and calculating:

- Transaction count using `COUNT(*)`.
- Combined order value using `SUM(total_amount)`.

## Findings

| Payment Status | Transactions | Total Value |
|---|---:|---:|
| Failed | 1 | $45.00 |
| Paid | 7 | $1,055.49 |
| Pending | 1 | $199.99 |
| Refunded | 1 | $35.00 |

## Preliminary Assessment

The payment breakdown provides visibility into transaction outcomes and helps identify areas requiring further investigation.

Potential concerns include:

- Failed transactions that may require payment-provider investigation.
- Pending transactions that may indicate delayed payment confirmation.
- Refunds requiring reconciliation against payment-provider records.

## Recommended Next Steps

- Compare payment outcomes against payment-provider reports.
- Investigate failed transactions and determine whether retries are appropriate.
- Check whether pending payments exceed expected processing times.
- Reconcile refunds against actual payment-provider records.

## Conclusion

The SQL query successfully summarized transaction counts and associated order values by payment status.

No payment-system malfunction can be established from this dataset alone.

**Status:** Summary completed — further reconciliation required to identify discrepancies.

