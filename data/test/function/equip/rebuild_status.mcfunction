#> test:equip/rebuild_status
# 装備が変わったので主要ステータスを組み直し、最大値を超えたHP/MPを切り詰める
# @context プレイヤー
# @within
#   function test:battle/turn_start_player
#   function test:equip/recalc
#   function test:job/refresh_bonus

function test:status/update {status:"atk"}
function test:status/update {status:"def"}
function test:status/update {status:"hp_max"}
function test:status/update {status:"mp_max"}
function test:status/update {status:"crit_rate"}
function test:status/update {status:"crit_damage"}
function test:status/update {status:"effect_damage"}
function test:status/update {status:"magic_efficiency"}
function test:status/update {status:"divergence"}
function test:status/update {status:"mp_regene"}
function test:status/update {status:"hp_regene"}

# 0を足すと最大値で切るだけになる
scoreboard players set #b test.big.hi 0
scoreboard players set #b test.big.lo 0
function test:status/hp/heal
scoreboard players set #b test.big.hi 0
scoreboard players set #b test.big.lo 0
function test:status/mp/heal
