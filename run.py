import sqlite3
from pathlib import Path

here = Path(__file__).parent
conn = sqlite3.connect(":memory:")
conn.executescript((here / "schema.sql").read_text())

expected = {
    1: [(9000,)],
    2: [("Engineering", "Bilal", 9500), ("Sales", "Zain", 6400), ("Support", "Noor", 4000)],
    3: [("Bilal", 9500, "Amna", 9000), ("Zain", 6400, "Omar", 6000)],
    4: [("Engineering", 3, 8500.0), ("Sales", 3, 5966.7)],
    5: [("Research",)],
}

blocks = [b.strip() for b in (here / "queries.sql").read_text().split("\n\n") if b.strip()]
for number, block in enumerate(blocks, 1):
    title = block.splitlines()[0].lstrip("- ")
    cur = conn.execute(block)
    rows = cur.fetchall()
    print(title)
    print("  " + " | ".join(col[0] for col in cur.description))
    for row in rows:
        print("  " + " | ".join(str(v) for v in row))
    if number in expected:
        assert rows == expected[number], (number, rows)
assert len(blocks) == 6
print("all queries ran")
