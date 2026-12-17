#> test:damage/pre_magic
# 戦闘中のアイテム式UIでは計算し直さない(test:status/refresh)
# @within function test:magic/prepare_damage
function test:status/refresh {status:"atk"}
function test:status/refresh {status:"hp_max"}
function test:status/refresh {status:"def"}
function test:status/refresh {status:"mp_max"}

# 魔法は物理を作らない(@s の物理は消しておく)
scoreboard players reset @s test.physics_damage.hi
scoreboard players reset @s test.physics_damage.lo

# 属性ごとのダメージ(#damage と @s。大きな数)
function test:damage/pre_el {src:"magic.player.data.magic",el:"fire"}
function test:damage/pre_el {src:"magic.player.data.magic",el:"water"}
function test:damage/pre_el {src:"magic.player.data.magic",el:"wood"}
function test:damage/pre_el {src:"magic.player.data.magic",el:"metal"}
function test:damage/pre_el {src:"magic.player.data.magic",el:"earth"}

# 属性を選ばない威力上昇(magic.loot.status.data.magic.atk)。選択中の属性(magic.player.effect)
# にのみ加算する。未選択なら対応するダメージそのものが発生しない(神秘なしの属性にダメージを作らない)
scoreboard players set #magic_atk_rate test.temporary 0
execute store result score #magic_atk_rate test.temporary run data get storage test: magic.player.data.magic.atk
execute unless score #magic_atk_rate test.temporary matches 0 run function test:damage/pre_magic_atk

scoreboard players operation #big_p test.temporary = #spell_multiplier test.temporary
function test:damage/el_pct {who:"@s",el:"fire"}
function test:damage/el_pct {who:"@s",el:"water"}
function test:damage/el_pct {who:"@s",el:"wood"}
function test:damage/el_pct {who:"@s",el:"metal"}
function test:damage/el_pct {who:"@s",el:"earth"}
