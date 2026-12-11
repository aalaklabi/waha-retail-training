"""Reconcile the checked-in model exports against the 22 original course cases."""

import csv
from collections import defaultdict
from decimal import Decimal, ROUND_HALF_UP
from pathlib import Path

MODEL = Path(__file__).resolve().parent / "model"


def rows(name):
    with (MODEL / name).open(encoding="utf-8-sig", newline="") as source:
        yield from csv.DictReader(source)


def main():
    branches = {r["branch_id"]: r["branch_code"] for r in rows("data/DimBranch.csv")}
    dates = {r["date"] for r in rows("data/DimDate.csv")}
    expected = list(rows("qa/expected-results.csv"))
    totals = defaultdict(lambda: [0, set(), Decimal(0)])
    seen = set()
    for row in rows("data/FactSalesLines.csv"):
        key = (row["order_id"], row["line_no"])
        branch, day = branches[row["branch_id"]], row["order_date"]
        if key in seen or day not in dates:
            raise ValueError(f"Duplicate line or missing calendar date: {key}")
        seen.add(key)
        sales = Decimal(row["sales_before_returns"])
        if sales != Decimal(row["unit_price"]) * int(row["quantity"]) - Decimal(row["discount_amount"]):
            raise ValueError(f"Line sales mismatch: {key}")
        for scope in (("total", "2025"), ("branch", branch), ("month", day[:7]),
                      ("empty_branch_date", f"{branch} / {day}")):
            aggregate = totals[scope]
            aggregate[0] += 1
            aggregate[1].add(key[0])
            aggregate[2] += sales
    for row in expected:
        count, orders, sales = totals[row["scope"], row["key"]]
        average = (sales / len(orders)).quantize(Decimal("0.01"), rounding=ROUND_HALF_UP) if orders else None
        actual = (count, len(orders) or None, sales if orders else None, average)
        reference = (int(row["fact_rows"]), int(row["completed_orders_k5"]) if row["completed_orders_k5"] else None,
                     Decimal(row["sales_k3_sar"]) if row["sales_k3_sar"] else None,
                     Decimal(row["aov_k7_sar"]) if row["aov_k7_sar"] else None)
        if actual != reference:
            raise ValueError(f"{row['scope']} {row['key']}: {actual} != {reference}")
    if len(expected) != 22:
        raise ValueError("Missing original reference cases")
    print(f"{len(expected)} matched cases; {len(seen):,} reconciled fact rows.")


if __name__ == "__main__":
    main()
