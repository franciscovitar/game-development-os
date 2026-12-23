"""Sensibilidad a la coincidencia entre ritmo y planicie. Escenarios, sin personas ni azar."""
from statistics import median
from balance import run


def timeline(overlap):
    """Siempre 5 s de ritmo y 5 de planicie por ciclo de 20 s."""
    return [(3, 1)] * (5 - overlap) + [(3, 5)] * overlap + [(1, 5)] * (5 - overlap) + [(1, 1)] * (10 + overlap)


def report():
    print("policy,overlap,n,first_min,first_med,first_max,end_min,end_med,end_max")
    for policy in ("stack", "stronger", "cap5", "add"):
        for overlap in (0, 2, 5):
            schedule = timeline(overlap)
            results = [run(schedule=schedule, policy=policy, start=i) for i in range(20)]
            firsts = [r.first_buy for r in results]
            ends = [r.seconds for r in results]
            print(policy, overlap, len(results), min(firsts), median(firsts), max(firsts),
                  min(ends), median(ends), max(ends), sep=",")


def checks():
    n = 0
    for overlap in range(6):
        schedule = timeline(overlap)
        assert len(schedule) == 20
        assert sum(r == 3 for r, f in schedule) == 5
        assert sum(f == 5 for r, f in schedule) == 5
        assert sum(r * f for r, f in schedule) == 50 + 8 * overlap
        assert sum(r + f - 1 for r, f in schedule) == 50
        n += 5
        for i in range(20):
            ref = run(schedule=schedule, policy="stack", start=i)
            capped = run(schedule=schedule, policy="cap5", start=i)
            assert ref.removed == capped.removed == 2000.0
            assert ref.first_buy <= capped.first_buy
            if overlap == 0:
                assert ref == capped
                n += 1
            n += 2
    assert run(policy="stronger", rhythm=2, flat=2).first_buy == 30
    assert run(policy="cap5", rhythm=2, flat=2).first_buy == 15
    assert run(policy="cap5", rhythm=3, flat=5).first_buy == 12
    print(f"sensitivity={n + 3} failures=0")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Ejecutar sin -O para activar las comprobaciones")
    checks()
    report()
