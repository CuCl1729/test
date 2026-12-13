#> test:damage/pre_attack
# @within function test:attack/prepare_damage
execute if entity @s[type=player,tag=!attack_bonus_split] run function test:damage/migrate_attack_bonus

function test:status/refresh {status:"atk"}
function test:status/refresh {status:"hp_max"}
function test:status/refresh {status:"def"}

# 属性ごとのダメージ(#damage と @s。大きな数)
function test:damage/pre_el {src:"attack.player.damage",el:"fire"}
function test:damage/pre_el {src:"attack.player.damage",el:"water"}
function test:damage/pre_el {src:"attack.player.damage",el:"wood"}
function test:damage/pre_el {src:"attack.player.damage",el:"metal"}
function test:damage/pre_el {src:"attack.player.damage",el:"earth"}
function test:damage/pre_el {src:"attack.player.damage",el:"physics"}

# 与ダメ処理(@s だけに掛ける)
scoreboard players operation #big_p test.temporary = @s test.fire_damage.bonus
function test:damage/el_pct {who:"@s",el:"fire"}
scoreboard players operation #big_p test.temporary = @s test.water_damage.bonus
function test:damage/el_pct {who:"@s",el:"water"}
scoreboard players operation #big_p test.temporary = @s test.wood_damage.bonus
function test:damage/el_pct {who:"@s",el:"wood"}
scoreboard players operation #big_p test.temporary = @s test.metal_damage.bonus
function test:damage/el_pct {who:"@s",el:"metal"}
scoreboard players operation #big_p test.temporary = @s test.earth_damage.bonus
function test:damage/el_pct {who:"@s",el:"earth"}
scoreboard players operation #big_p test.temporary = @s test.physics_damage.bonus
function test:damage/el_pct {who:"@s",el:"physics"}
