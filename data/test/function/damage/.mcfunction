#> test:damage/
# @within
#   function test:action_ai/hit
#   function test:action_ai/move/hit
#   function test:attack/hit_apply
#   function test:battle/action/deal
#   function test:battle/action/job_skill/hit_one
#   function test:battle/enemy_ai/part/magic_hit
#   function test:magic/hit
scoreboard players operation #victim test.fire_damage.hi = #damage test.fire_damage.hi
scoreboard players operation #victim test.fire_damage.lo = #damage test.fire_damage.lo
scoreboard players operation #victim test.water_damage.hi = #damage test.water_damage.hi
scoreboard players operation #victim test.water_damage.lo = #damage test.water_damage.lo
scoreboard players operation #victim test.wood_damage.hi = #damage test.wood_damage.hi
scoreboard players operation #victim test.wood_damage.lo = #damage test.wood_damage.lo
scoreboard players operation #victim test.metal_damage.hi = #damage test.metal_damage.hi
scoreboard players operation #victim test.metal_damage.lo = #damage test.metal_damage.lo
scoreboard players operation #victim test.earth_damage.hi = #damage test.earth_damage.hi
scoreboard players operation #victim test.earth_damage.lo = #damage test.earth_damage.lo
scoreboard players operation #victim test.physics_damage.hi = #damage test.physics_damage.hi
scoreboard players operation #victim test.physics_damage.lo = #damage test.physics_damage.lo

# クリティカル判定。crit_rateは1万分率なので、1..10000の抽選値が会心率以下なら発生
# (抽選はtest:rng/roll経由。デバッグメニューから固定・シードでの再現ができる)。
# #crit_hitはダメージログ(test:debug/trace/damage/result)用に結果を残しておくもの
scoreboard players set #crit_roll test.temporary 0
execute store result score #crit_roll test.temporary run function test:rng/roll {key:"crit",min:1,max:10000}
scoreboard players set #crit_hit test.temporary 0
execute if score #crit_roll test.temporary <= #damage test.status.crit_rate run scoreboard players set #crit_hit test.temporary 1
execute if score #crit_hit test.temporary matches 1 run function test:damage/crit
# ほかの倍率と独立に掛かる倍率(別枠乗算)を足すならここ: #big_p に % を入れて test:damage/set/scale {who:"#victim"}
# 特殊合成の「相手の状態で増えるダメージ」。武器の攻撃の場面でだけ入っている(ターン制の通常攻撃は battle_ench)
execute if data storage test: buff_from.ench.fx.vs[0] run function test:enchant/fx/run {path:"buff_from.ench.fx.vs"}
execute if data storage test: battle_ench.fx.vs[0] run function test:enchant/fx/run {path:"battle_ench.fx.vs"}

# 防御の通過倍率(test:damage/def_rate に計算の説明がある)
function test:damage/def_rate

# 属性ごとのダメージ処理
function test:damage/apply_type {type:"fire"}
function test:damage/apply_type {type:"water"}
function test:damage/apply_type {type:"wood"}
function test:damage/apply_type {type:"metal"}
function test:damage/apply_type {type:"earth"}
function test:damage/apply_type {type:"physics"}
function test:status/hp/sync

execute if score #log_damage test.debug.enabled matches 1 run function test:debug/trace/damage/result

# ダメージを受けたプレイヤーの防具のセット効果(damaged)。倒れた場合は動かさない
execute if entity @s[type=player,scores={test.status.alive=1}] run function test:equip/event {event:"damaged"}
execute if entity @s[type=player,scores={test.status.alive=1}] run function test:enchant/fx/hurt

execute if score @s test.status.alive matches 0 run function test:damage/kill