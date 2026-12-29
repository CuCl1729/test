---
paths:
  - "data/test/function/mine/**"
  - "data/test/function/machine/**"
  - "data/test/function/factory/**"
  - "data/test/function/farm/**"
  - "data/test/function/crop/**"
  - "data/test/function/item/ore/**"
  - "data/test/function/item/machine/**"
  - "data/test/function/init/asset/mine/**"
  - "data/test/function/init/asset/ore/**"
  - "data/test/function/init/asset/pickaxe/**"
  - "data/test/function/init/asset/machine/**"
  - "data/test/function/init/asset/refine/**"
  - "data/test/function/init/asset/crop/**"
---

# 採掘、機械、工場、農耕

- **Mining** (pickaxes, mines, veins, ores). Players are in adventure mode, so terrain can't be broken; only
  the veins' ore blocks can, through the pickaxe's `can_break`. A mine is only a place (area, entrance, reset
  interval). A vein is a reusable kind (one ore block → one ore kind, required rank, rarity weights, and a
  shape structure) placed anywhere by **vein markers**: invisible marker armor stands tagged `mine_vein` with
  `data.vein = "<vein id>"`. A marker belongs to whichever mine's area contains it. The two maps share terrain
  and coordinates, so markers are placed once for both: `debug/spawn_vein {id}` puts one at the block corner
  under you in **both** `test:action` and `test:turn`. A vein's spawn egg (`mine/egg/give {id}`,
  `custom_data.test.egg:"vein:<id>"`, the debug menu's [エッグ]) does the same at the block in front of the face it
  is used on (`trigger/place` → `mine/egg/place`). Both go through `debug/vein_put` (coordinates passed as numbers to `debug/vein_place`;
  an existing marker at that spot is kept if it's the same vein, replaced otherwise), and `debug/remove_vein`
  removes within 2 blocks in both. The other map is usually unloaded, so these (and `debug/check_veins`) do
  nothing and offer `debug/mine_load {mode:add|remove}` (forceloads every mine area in both maps; saved with
  the world, so turn it off afterwards) when a spot isn't loaded (`debug/vein_loaded`).
  - Registries (generated from アイテム (原石 rows) / 鉱山 / 鉱脈 / 道具 (`pickaxe` rows)): `asset.ore.<id> = {item, name}`,
    `asset.mine.<id> = {name, area:{x1,y1,z1,dx,dy,dz}, entrance:{x,y,z}, interval}`,
    `asset.vein.<id> = {block, ore, rank, weights:[{rare,weight}], weight_total, structure}`,
    `asset.pickaxe.<id> = {item, name, rank, speed, blocks}` (`blocks` = the ore blocks of every vein whose
    rank ≤ the pickaxe's, computed by the script), plus `asset.{ore,mine,vein,pickaxe}_ids`.
  - Pickaxe: `item/pickaxe/build {id}` sets `custom_data.test.pickaxe {id,rank}`, `can_break {blocks}`,
    `tool {rules:[{blocks,speed,correct_for_drops:true}]}` (needed: vanilla ores drop nothing without the right
    tool tier, whatever the base item is), `unbreakable`, and hides those in `tooltip_display`. Given by
    `item/pickaxe/give {id}`.
  - **Each vein's ore block is used only for that vein, inside its mine.** The script overwrites that block's
    loot table for the whole map with one token item (`custom_data.test.ore_token:"<vein id>"`, the ore's look
    and name).
  - Ores, staged ores and tokens use the common base item (`asset.ore.<id>.item` = `minecraft:recovery_compass`,
    see Materials); the look comes from `minecraft:item_model` = the アイテム tab's 見た目 column
    (`asset.ore.<id>.model`).
  - Token → ore: `cache/update` runs `mine/token/convert` **before** copying `player_data` (so `equip/recalc`
    sees the result). Per vein id it `clear`s the tokens, rolls each one's rarity (rng key `ore_rarity`,
    1..`weight_total`, walking `weights`), and gives the ores per rarity with `item/ore/give {id,rare,count}`.
    Ores are `custom_data.test.ore = {kind, rare}` only (`item/ore/build {id,rare,stage}` with stage 0; name color = rarity, 3–5 like
    equipment), so equal ones stack. `item/ore/give` inserts directly (not `loot/give`, whose
    `tooltip_display` breaks stacking) in stacks of 64 and drops what didn't fit at the player's feet:
    `loot give` silently loses overflow, so it compares the count before/after with `clear … 0`.
  - Reset: every second `mine/tick_second` checks each mine in `test:action` and `test:turn` separately
    (`storage test: mine_state.<action|turn>.<id> = {occupied, ready_at}`; `ready_at` is game time in ticks
    from `time query gametime`). When a mine goes from empty to occupied and `ready_at` has passed,
    `mine/reset {id,dim}` makes every vein marker inside the area place its vein's structure at its own
    position (`mine/place_veins` → `place_vein` → `place template <structure> ~ ~ ~`; files live in
    `data/test/structure/vein/`, saved with structure voids around the ore so tunnels aren't filled), moves
    players whose feet or head block is a vein ore (`#test:mine_ores`; standing in a torch, rail or water
    doesn't count) to the entrance (`mine/rescue`), and sets `ready_at = now + interval × 20`.
    The arena is never checked. Debug menu: `debug/reset_mine` resets the mine you're standing in regardless
    of the interval; `debug/mine_status` lists each mine's state; per-vein placement buttons,
    `debug/remove_vein`, `debug/show_veins {visible}` (name tags within 64), `debug/mine_load`, and
    `debug/check_veins`, which compares each mine's markers between the two maps (same selection as
    `place_veins`) and lists those present on one side only or with a different vein at the same spot, with
    buttons to fix each line (`debug/vein_fix_place` / `vein_fix_remove`).
- **Machines** (3×3×3 multiblock ore processing; `machine/`). Players build them in their factory plot (see
  "Factory"; survival there), feed them with hoppers, and they turn ores into materials. They never run in
  `test:arena`, and only while their chunk is loaded (factory plots are always forceloaded; machines built
  elsewhere before the factory existed keep running but no new ones can be placed outside it).
  - Shape: the core is the center of a 3×3×3 cube; each of the 26 shell positions (`asset.machine_shell`,
    offsets `{x,y,z}` from the core, checked with `positioned ~x ~y ~z`, no facing) must be a casing, an input
    port or an output port. All casings must be the same kind; at least one input and one valid output port.
  - Blocks (tags in `data/test/tags/block/`): input ports `#test:machine_inputs` (dropper; hoppers feed
    them), output ports `#test:machine_outputs` (dispenser; its own inventory is the buffer, and it pushes
    into the container its `facing` points at, set when placed; a port facing into the machine doesn't
    count), cores `#test:machine_cores` (never a furnace-like or hopper-fed block), and casings
    `#test:machine_casings` (generated). **Machine blocks may be used anywhere on the maps** (decorations
    included): the action/turn maps are adventure, and the casing/port loot tables only drop the named part
    when broken inside the factory (`location_check` on `dimension: test:factory`; vanilla drop elsewhere).
    **Only the cores' loot tables are overridden for the whole map** (they drop nothing, even when blown up),
    because breaking a core is how a machine returns its egg.
  - Casings (sheet tab 筐体, generated `init/asset/machine/generated/casings`):
    `asset.casing.<id> = {block, name, speed, by_bonus, fuel_use}` + `asset.casing_ids`, and the item
    `asset.machine_item.casing_<id>`. `speed` = progress per second in % (100 = the machine's `time` seconds),
    `by_bonus` = % added to every by-product chance, `fuel_use` = fuel per process in % (100 = one use).
  - Items: `asset.machine_item.<id> = {item, name, kind}` (`init/asset/machine`: port_in 搬入口, port_out 搬出口,
    wrench; casings are added by the generated file; hoppers are plain vanilla), built by
    `item/machine/build {id}` and given directly by `item/machine/give {id,count}` (not `loot/give`). `place`
    items carry only custom_data and a name (no `can_place_on`: the factory is survival). Their blocks' loot
    tables (hand-written `dropper`/`dispenser`, generated for casings) drop, inside the factory, the same item
    with **exactly** the same components, or they won't stack — change both together. The wrench has `tool`
    (`#test:machine_breakable`, `correct_for_drops`: in survival, droppers and metal blocks drop nothing
    without the right tool) and is unbreakable; no `can_break`.
  - Registry (hand-written, `init/asset/machine`): `asset.machine.<id> = {name, core, kind?:"pre"|"smelt",
    stage?, stage_prefix?, stage_model?, fluid?:{id,n}, time?}`; the machine kind is decided by the core block only. A machine
    without `kind` takes no ores, only 加工 rows (below). Keep each entry on one line: the generator reads it by regex.
    `init/asset/machine/stage_*` builds `asset.ore_stage.s<stage> = {prefix, model}` from the `pre`
    machines. The script reads the `kind:"pre"` ids from this file to validate the 前処理の副産物 tab.
  - Placing: `machine/give_egg {id}` (like `station/give_egg`) → `trigger/place` → `machine/place`: the egg's
    spot is the bottom center, so the marker (armor_stand, `tag=machine`,
    `data.machine = {id, processing?, label, casing, ghost}`, number `test.machine.id`) moves one block up to
    the core's center, and the core is placed if it is in `test:factory` and its own block is air; otherwise
    the egg is returned (機械は工場の中の空いた所に置く). Before that, `trigger/place` → `machine/place/locked` returns the egg
    (未研究) unless the placer has `test.unlock.machine.<id>` (see `field.md`; `debug/spawn_machine` skips it). Outside the factory (adventure) the egg can't even be
    used on a block. A `text_display` passenger (`machine_label`) shows
    `<name> [<state>] 燃料 <n>`.
  - Every second (`tick` → `machine/tick_second`): no core (broken with the wrench) → drop the egg and the
    item being processed and `pending`, remove the ghosts, disappear. Then `machine/shape/check` walks the shell (missing
    positions, mixed casings, input ports, output targets) and `machine/ghost/update` shows ghosts:
    `block_display`s (`tag=machine_ghost`, owner in `test.machine.id`, block state written as `{id:"…"}` —
    `{Name:…}` doesn't parse in 26.3) of the found casing (else the first casing) at missing spots while a
    player is within 16 blocks. States: 未完成 / 筐体が混在 / 搬入口なし / 搬出口なし (progress kept), else
    `machine/run`:
    1. sort every input port (`port/sort*`): fuel (`asset.fuel`) is absorbed at once into `test.machine.fuel`
       (×100; up to `asset.config.machine_fuel_max` × 100, the rest stays in the port); ores the machine takes
       stay; anything else (non-ores, tokens, an ore whose stage isn't exactly `stage − 1` for `pre`) goes to
       the outputs, so hopper lines never clog.
    2. if processing, add the casing's `speed` to `test.machine.progress` (×100); at `time × 100` finish.
    3. if idle and an input port holds an ore: needs `fuel_use` stored fuel (else 燃料切れ), subtracts it and
       moves one ore into `data.machine.processing`. With no ore, `process/start` looks for a 加工 row it can start.
    4. everything produced (and ejected) is put into the output ports' own inventories (`port/out/place_all`,
       starting port rotated by `test.machine.out_rr`, next port when full). What fits nowhere is kept in
       `data.machine.pending`; while it exists the machine doesn't progress or start (搬出口がいっぱい).
    5. each output port pushes its contents into the block its `facing` points at, if that is a container
       (`port/out/push_all`, up to 16 items per port per second); otherwise they stay in the port.
    Items are inserted one at a time with `loot insert ~ ~ ~ loot {pools:[…set_components…]}` (`port/out/insert_one`):
    an inline loot table works in any dimension, and one item at a time tells via the result whether it fit
    (`loot insert` silently discards what doesn't).
  - Stages: `pre` machines output the same ore with `stage + 1` (`item/ore/build {id,rare,stage}` → name
    `<stage_prefix><ore name>`, look `stage_model`; `custom_data.test.ore = {kind, rare, stage}`), always one,
    plus by-products from `asset.pre_by.<machine>.<ore>` (rng key `pre_by`). A pre machine accepts only stage
    `its stage − 1`, so passes can't be repeated; add a 3rd-stage machine with `stage:2`. The smelter
    (`smelt`) accepts any stage and rolls `asset.refine.<ore>`: one main product by weight
    (`weight + weight_rare × (rare − 1)`, rng `refine_main`, count `count + count_stage × stage`) and each
    by-product row independently (`chance + chance_rare × (rare − 1) + chance_stage × stage` % + the casing's
    `by_bonus`, rng `refine_by`). Results are logged with `debug/log`. Materials come from
    `item/material/build`.
  - Recipes (sheet tab 加工 → `asset.process.<machine>` = [{id, in:[{pred, n}], fluid?, time, out, by, fluid_out?}], `process/`):
    any machine can have rows, the ore machines too. The first row (sheet order) whose ingredients (summed over all input ports) and
    fluid are there starts; what it took is kept in `data.machine.job.items` and drops if the core is broken. `by` rolls rng
    `process_by`. `asset.process_in.<machine>` says what stays in an input port; everything else goes to the outputs.
    - Coal is fuel first: once the machine's fuel is full the rest stays in the port and serves as an ingredient. A row whose
      ingredients are all fuels is an error.
    - A port full of one ingredient waits for the other one: feed each ingredient into its own port.
  - Fluids (`fluid/`): amounts are cells, in `data.machine.tank.<fluid>` on the marker, up to `asset.config.machine_tank_max` each
    (lost when the core is broken). A fluid exists because its アイテム row `cell_<fluid>` (種類 セル, 名前 `<液体>のセル`) exists.
    `asset.process_fluid.<machine> = {in, out}`: each second one full cell per `in` fluid is emptied (the empty cell goes out) and one
    empty cell per `out` fluid is filled. Water also fills up at once from a source block next to an input port. One machine can't
    both use and make the same fluid (generator error).
  - Generated (sheet tabs 精錬の主産物 / 精錬の副産物 / 前処理の副産物 / 燃料 / 加工): `init/asset/refine/generated/{refine,fuels,processes}`.
    Fuel is matched by item id only.
  - Debug menu 機械: one button per casing, ports/hoppers/wrench, each machine's egg and
    `debug/spawn_machine {id}` (core one block above your feet), coal, and `debug/machine_status`
    (label with state and fuel, casing, progress, item being processed for machines within 16).
- **Factory** (`test:factory`, 工場; `factory/`): a void dimension (`data/test/dimension/factory.json`: flat,
  one bedrock layer at y=-64, biome `minecraft:the_void` so nothing spawns, no structures) where each player
  has their own plot to build machines in survival.
  - Plots: a player's number is `test.factory.plot` (1, 2, …; `factory/assign` takes `#factory_next` on the
    first visit and never changes it). `factory/plot_area {n}` → `factory_work.plot = {n, x0, z0, x1, z1,
    floor, wall, ceil, cx, cz}`: plot n's corner is (n × `factory_plot_spacing`, 0), size `factory_plot_size`
    (a multiple of 16, so a plot is whole chunks), floor `factory_floor_y`, buildable up to `factory_top_y`
    (all in `asset.config`, sheet tab 定数).
  - `factory/ensure_built` (macro on the plot) forceloads the plot's chunks in `test:factory` (kept forever,
    so machines and hoppers run while nobody is there), and once they are loaded (`execute if loaded`; not in
    the same tick as the forceload) fills the bedrock floor and the barrier walls (the plot's outermost ring,
    so 46×46 inside) and ceiling, recording `storage test: factory_state.built.p<n>` (never wiped by init).
    Returns 1 when built, 0 when still waiting.
  - Key 工場の鍵: a clock with `custom_data.test {right_click:true, factory_key:1b}`, `consumable` (as the
    status check item) and `item_model` trial_key (`debug/give_factory_key`). `trigger/right_click/mainhand` →
    `factory/key` (ignores repeats within 20 ticks via `test.factory.cooldown`, since holding right-click fires
    every tick) → `factory/use`: refused in battle, while downed, in `test:arena`; in the factory →
    `factory/leave` (back to the position/rotation/dimension saved in the player's oh_my_dat
    `factory_return`, or `factory_return_x/y/z` in `test:action` if none); elsewhere → `factory/enter` (save
    the position, assign, tag `factory_going`, `factory/go_try`; `tick` retries `go_try` every tick until the
    plot is built, so nobody lands in empty air).
  - Game mode: `tick` sets adventure → survival inside `test:factory` and survival → adventure everywhere
    else (creative/spectator untouched), so respawning or relogging elsewhere also switches back.
  - Debug menu 工場: key, `factory/use` (go / return), `debug/factory_info` (number, corners, built,
    `forceload query`), `debug/factory_goto {n}` (any plot, for creative).
- **Farming** (`crop/`, `farm/`).
  - Normal crops: the script overrides `blocks/{wheat,carrots,potatoes,beetroots}.json` (作物 rows of the ドロップ tab →
    `init/asset/crop/generated/crops`, `asset.crop.<block> = {drops:[{item,min,max}]}`): when mature
    (`match_block` with the max `age`) one token (`custom_data.test.crop_token:"<block>"`), otherwise the vanilla
    young drop (seed/carrot/potato). `cache/update` → `crop/token/convert` clears the tokens and rolls each row's
    count (rng `crop_drop`). Growth itself stays vanilla (random ticks, bone meal): an accepted exception to the
    rng rule. Other crops (melon, pumpkin, sugar cane, …) keep vanilla drops. Tokens only convert in a player's
    inventory (one picked up from a chest/hopper converts then).
  - Magic crops (sheet tab 魔法作物 → `init/asset/crop/generated/magic_crops`): `asset.magic_crop.<id> = {name,
    seed_item, seed_model, block, ages, last, step, essence, min, max, seed_chance}`; `ages[stage]` is the
    borrowed vanilla crop's `age` for the look, `step` = ticks per stage (成長時間 × 20 ÷ (段階数 − 1), so the
    whole growth takes 成長時間). They are entities, not crop blocks, so random ticks, bone meal, water and
    trampling can't grow or break them: an `interaction` (`tag=magic_crop`, `data.crop = {id, stage, next_at}`
    with `next_at` in game time) and a `block_display` (`tag=magic_crop_display`, at the block corner).
  - Seeds (`item/magic_seed/build {id}`, `custom_data.test.magic_seed`, `consumable` like the status item)
    are planted by right click (`trigger/right_click/mainhand` → `farm/plant`, ray from the eyes, 5 blocks):
    only in `test:factory`, on farmland with air above and no magic crop there, and only once researched
    (`test.unlock.crop.<id>`, else 未研究; see `field.md`). `item_used_on_block` doesn't
    fire for an item without a use behavior, hence the right-click trigger.
  - Growth: `tick`'s 1-second clock → `farm/tick` for crops in `test:factory` (plots are forceloaded): if the
    block below isn't farmland any more the crop pops its seed (`farm/pop`); otherwise `farm/grow` advances
    every elapsed stage at once.
  - Right click (`gather/interact`, same `trigger/gather` advancement and UUID match as gathering points) →
    `farm/harvest`: not mature → `あと X分Y秒`; mature → essence (rng `crop_yield`, min..max) and, with
    `seed_chance` % (rng `crop_seed`), one more seed, then back to stage 0 (no replanting). Left click
    (`trigger/crop_hit`, `player_hurt_entity` on an interaction → `farm/attacked`, matched by `attack.player`)
    uproots it and drops its seed.
  - Debug menu 農耕: all magic seeds, vanilla seeds, all essences, nearby status, mature nearby.
