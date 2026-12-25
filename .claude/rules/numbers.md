---
paths:
  - "data/test/function/big/**"
  - "data/test/function/status/**"
  - "data/test/function/damage/**"
  - "data/test/function/init/asset/status/**"
---

# 大きな数、HPとMP

- **Big numbers** (`big/`): values that may pass 32 bits are two objectives, `<name>.hi` and `<name>.lo`, with value =
  hi × 10000 + lo, lo always 0..9999 and the sign only in hi (−1 is hi −1, lo 9999). The range is about ±2147億 in display
  units; results past it clamp. The library works on the registers `#a` / `#b` (`test.big.hi` / `.lo`) with arguments on
  `test.temporary`: `add`, `sub`, `mul_pct` (`#big_p` %, up to ±200000), `div_int` (`#big_p` 1..214748, remainder
  `#big_r`), `cmp` (returns −1/0/1), `from_int` (`#big_x`), `to_int` (saturating), `mul_int` (`#big_x` × `#big_y`, exact),
  `text` / `text_int` (`storage test: big.text`, commas, value ÷ 100). The per-element damage `test.<el>_damage.hi/.lo`
  uses it, and so do `atk`, `def`, `hp_max`, `mp_max`, `hp_regene` and `mp_regene`, and the current
  `test.status.hp` / `.mp` (also `.hi`/`.lo`, but not in `asset.big_stat`: they aren't composed stats). `damage/def_rate` reads def as hi/lo in one
  `compute` (def ÷ 100 = hi × 100 + lo ÷ 100); a negative def, or one with no `.hi` yet, counts as 0.
  A stat is big when `init/scoreboard` declares `test.status.base.<stat>.hi`. The generator then lists it in
  `asset.big_stat`, and its equipment `<stat>_add` in `asset.big_add`. For a big stat, these are `.hi`/`.lo` pairs:
  `test.status`, `.base`, `.gear`, `test.buff`, `.buff.flat`, `test.job_bonus`, `test.level_bonus` and
  `test.equip.<stat>_add`. `test.buff.m` and per-item values stay int. In storage it is `{hi, lo}`: the ledger's frozen
  add values and `refs`, passives, layer results, and enemy `stats`. Every generic `$(status)` function dispatches
  on `asset.big_stat.$(status)` to its `_big` twin. Only the published total clamps (`status/compose`, the layers'
  `stats`); an intermediate that overflows refuses. A failed `compute` stores 0, so every overflowing `compute` needs
  `execute store success` and a fallback.
  An objective that doesn't exist only fails that one line at run time, so after renaming one run
  `node tools/bignum/check-old-names.cjs` (its `REMOVED` table lists the old names; 0 lines expected).
- **Saves from before the big numbers** are converted once by `big/migrate/`, run from `load` and from the top of
  `tick` for every entity that still holds the old `test.status.hp`. Each old score becomes `.hi`/`.lo` unless `.hi`
  is already set, then it is reset. Players are rebuilt (`job/refresh_bonus`) and ledgers go to version 5. Only that
  folder may name the old objectives. They stay in the world for offline players, and `uninstall` removes them.
- **Alive** is `test.status.alive` (1 while HP ≥ 1, else 0), never an HP range. Every HP write is followed by
  `test:status/hp/sync` (as that entity), which also clamps HP below 0 to 0; the first line of `tick` syncs anything
  written directly (`/scoreboard`) or missing `alive`.
- **HP and MP writes** go through the primitives, with the amount in `#b` (`test.big.hi`/`.lo`): `status/hp/lose`
  (damage), `status/hp/heal` and `status/mp/heal` (add, clamp at the max when the entity has one; `#b` = 0 only
  clamps; MP never goes below 0). `status/mp/spend` pays a 32-bit cost in `#big_x` exactly (returns 1, or 0 and changes
  nothing). Ratios go through `status/hp_ratio` (`#hp_digits` 1 or 2 → `#hp_ratio`): exact while the max is below
  1億 internally, an approximation from the `hi` parts above it (HP bar and the AI's `hp_below` only; never for a
  rule a player can check exactly, like `equip/proc/watch/below`). Players see HP/MP as `big/text` (÷ 100, commas):
  `big/text_score {obj, to}` writes it to storage, for `tellraw` with `interpret:true`. The HP bar re-renders only
  when HP, max or visibility changed (its cache is the display's own `test.hp_display.*`; `buff/refresh_icons` clears
  `.vis`). Buff heal/damage row values and the resource totals in `buff/resource/` are `{hi, lo}` too.
- `test.<domain>.work` / `test.temporary` / `test.buff.work` objectives are scratch space reused across
  many functions for intermediate values (loop counters, per-call temporaries) — not persistent state.
