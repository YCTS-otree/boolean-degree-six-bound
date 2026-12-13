"""BC-001 arithmetic cross-check. No external packages."""
from math import comb
from pathlib import Path
import json
from profiles import profiles, budget, walsh
from independent.check import check

if not __debug__:
    raise RuntimeError("Run with assertions enabled")
rows = check()
assert rows == json.loads((Path(__file__).parent/'independent/profiles.json').read_text())
all_rows = list(profiles(20, 6))
passed = sorted(a for a in all_rows if budget(20, 6, a) >= 0)
assert len(all_rows) == 24890 and len(passed) == len(rows) == 8
for a, r in zip(passed, rows):
    assert list(walsh(a, 6)) == r['walsh']
    assert [sum(comb(20-i,k-i)*v for i,v in enumerate(a) if i <= k)
            for k in range(21)] == r['layers']
    assert budget(20, 6, a) == r['slack']
    assert r['repaired_at_least'] >= 381
print("Both computations agree on all eight profiles. Minimum repaired size 381.")
