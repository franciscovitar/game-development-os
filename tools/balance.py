"""Experimento determinista de unidades y sensibilidad. Python 3.10+, sin dependencias."""
from dataclasses import dataclass
from math import ceil, isfinite


@dataclass(frozen=True)
class Result:
    seconds: int
    first_buy: int | None
    upgrades: int
    dust: float
    removed: float


def run(rate=1.0, rhythm=1.0, flat=1.0, growth=1.8, helper=0.0,
        volume=2000.0, buy=True, budget=7200, schedule=None, policy="stack", start=0):
    """Una decisión por segundo. Cadencia altera extracción, planicie altera polvo."""
    params = rate, rhythm, flat, growth, helper, volume
    if not all(isfinite(x) for x in params) or min(rate, volume) <= 0 or helper < 0:
        raise ValueError("unidades o tasa inválidas")
    if growth < 1 or not (1 <= rhythm <= 3 and 1 <= flat <= 5):
        raise ValueError("multiplicadores fuera de rango")
    if policy not in {"stack", "stronger", "cap5", "add"}:
        raise ValueError("política inválida")
    if schedule is None:
        schedule = [(rhythm, flat)]
    if not schedule or any(not (1 <= r <= 3 and 1 <= f <= 5) for r, f in schedule):
        raise ValueError("secuencia inválida")
    left, wallet, level, first = volume, 0.0, 0, None
    for t in range(1, budget + 1):
        r, f = schedule[(start + t - 1) % len(schedule)]
        # Se conserva extracción física. Limitar sólo el ingreso evita alterar el gesto.
        if policy == "add":
            f = (r + f - 1) / r
        elif policy == "stronger":
            f = max(r, f) / r
        elif policy == "cap5":
            f = min(r * f, 5.0) / r
        work = min(left, rate * r * 1.25 ** level)
        left -= work
        auto = min(left, helper if level >= 2 else 0.0)
        left -= auto
        wallet += work * f + auto
        if left <= 0:
            return Result(t, first, level, wallet, volume - left)
        price = ceil(60 * growth ** level)
        if buy and level < 8 and wallet >= price:
            wallet -= price
            level += 1
            first = first or t
    raise TimeoutError("escenario sin completar en el horizonte")


def checks():
    assert run(buy=False).seconds == 2000
    assert run(buy=False, rhythm=3, flat=5).dust == 10000
    assert run().first_buy == 60
    assert run(flat=5).first_buy == 12
    assert run(rhythm=3, flat=5).first_buy == 4
    assert run(volume=1).first_buy is None
    assert run(helper=99999).removed == 2000
    assert run(helper=99999).dust >= 0
    assert run(growth=2.2).seconds >= run(growth=1.4).seconds
    assert run(rate=0.5).seconds > run(rate=1.5).seconds


if __name__ == "__main__":
    checks()
    print("scenario,seconds,first_buy,upgrades,dust,removed")
    for label, options in [
        ("sin comprar", dict(buy=False)), ("base", {}),
        ("mitad de actividad", dict(rate=0.5)), ("ritmo", dict(rhythm=3)),
        ("planicie", dict(flat=5)), ("ambos", dict(rhythm=3, flat=5)),
        ("precios altos", dict(growth=2.2)), ("ayudante", dict(helper=1)),
    ]:
        r = run(**options)
        print(f"{label},{r.seconds},{r.first_buy},{r.upgrades},{r.dust:.2f},{r.removed:.2f}")
