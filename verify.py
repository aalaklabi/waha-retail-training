"""Validate the exact public Waha Power BI exercise ZIP without extracting it."""

import argparse
import csv
import json
from collections import defaultdict
from decimal import Decimal, ROUND_HALF_UP
from hashlib import sha256
from io import TextIOWrapper
from pathlib import Path
from zipfile import ZipFile

PACKAGE_HASH = "6d51d96aacfabc1e509f149e07556bed8d3aed999a67a7a853ce78180865b0af"


def read_csv(archive, path):
    with TextIOWrapper(archive.open(path), encoding="utf-8-sig", newline="") as file:
        yield from csv.DictReader(file)


def check_package(path):
    if sha256(path.read_bytes()).hexdigest() != PACKAGE_HASH:
        raise ValueError("The supplied archive does not match the published exercise revision.")
    with ZipFile(path) as archive:
        branches = {r["branch_id"]: r["branch_code"]
                    for r in read_csv(archive, "power-bi/data/DimBranch.csv")}
        dates = {r["date"] for r in read_csv(archive, "power-bi/data/DimDate.csv")}
        expected = list(read_csv(archive, "power-bi/qa/expected-results.csv"))
        facts = defaultdict(lambda: {"rows": 0, "orders": set(), "sales": Decimal(0)})
        seen = set()
        for row in read_csv(archive, "power-bi/data/FactSalesLines.csv"):
            order = row["order_id"]
            key = (order, row["line_no"])
            day = row["order_date"]
            branch = branches[row["branch_id"]]
            if key in seen or day not in dates:
                raise ValueError(f"Duplicate key or date outside the model {key}")
            seen.add(key)
            amount = Decimal(row["sales_before_returns"])
            if amount != Decimal(row["unit_price"]) * int(row["quantity"]) - Decimal(row["discount_amount"]):
                raise ValueError(f"Line sales do not reconcile for {key}")
            for group in (("total", "2025"), ("branch", branch), ("month", day[:7]),
                          ("empty_branch_date", f"{branch} / {day}")):
                facts[group]["rows"] += 1
                facts[group]["orders"].add(order)
                facts[group]["sales"] += amount
    for row in expected:
        group = (row["scope"], row["key"])
        actual = facts[group]
        orders = len(actual["orders"])
        average = (actual["sales"] / orders).quantize(Decimal("0.01"), rounding=ROUND_HALF_UP) if orders else None
        found = (actual["rows"], orders or None, actual["sales"] if orders else None, average)
        reference = (int(row["fact_rows"]), int(row["completed_orders_k5"]) if row["completed_orders_k5"] else None,
                     Decimal(row["sales_k3_sar"]) if row["sales_k3_sar"] else None,
                     Decimal(row["aov_k7_sar"]) if row["aov_k7_sar"] else None)
        if found != reference:
            raise ValueError(f"{group} mismatch: {found} != {reference}")
    if len(expected) != 22:
        raise ValueError("Missing verification scenarios")
    total = facts["total", "2025"]
    return dict(checks=len(expected), lines=total["rows"], orders=len(total["orders"]),
                sales_sar=str(total["sales"]))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("archive", type=Path)
    print(json.dumps(check_package(parser.parse_args().archive), indent=2))
