#> test:magic/prepare_damage
# magic.player から属性ダメージ(@s test.<属性>_damage)を決める。
# 魔法の与ダメ補正(magic_damage_bonus)→ test:damage/pre_magic → 神秘(effect_damage)の順。
# リアルタイムの test:magic/ とターン制(test:battle/action/skill_cast/prepare_damage)の両方で使う
# @context 詠唱者
# @within
#   function test:action/cast
#   function test:battle/action/skill_cast/prepare_damage
#   function test:magic/beam/tick
#   function test:magic/chain/start

# 前回の武器弾のaction_hitが残っていると、今回の呪文(純粋な魔法)に誤って引き継がれるため先に消す
data remove storage test: action_hit

# magic.player.data.action が武器の記録(手替え後の通常攻撃再現など)なら、
# test:action/weapon/prepare が武器ダメージ6チャンネルだけを戻して完了する(以降の呪文計算は不要)
execute if data storage test: magic.player.data.action{kind:"weapon"} run return run function test:action/weapon/prepare

# 魔法の与ダメ補正 = 魔法そのものの補正 + 両手に持った杖などの「魔法ダメージ%」(test:magic/wand_bonus)
function test:magic/wand_bonus
execute store result score #spell_multiplier test.temporary run data get storage test: magic.player.magic_damage_bonus
scoreboard players add #spell_multiplier test.temporary 100
scoreboard players operation #spell_multiplier test.temporary += @s test.magic.wand_bonus

function test:damage/pre_magic
function test:status/refresh {status:"effect_damage"}

# effect_damageは1万分率(10000で×1)。属性ダメージに掛けてから10000で割ると、攻撃力が高いとき(剣を持ったまま
# 自動発動した魔法など)に2^31を超えて負になり、damage/apply_typeでカンストしていたので、先に100で割ってから掛ける
scoreboard players operation @s test.fire_damage /= #100 test.constant
scoreboard players operation @s test.fire_damage *= @s test.status.effect_damage
scoreboard players operation @s test.fire_damage /= #100 test.constant

scoreboard players operation @s test.water_damage /= #100 test.constant
scoreboard players operation @s test.water_damage *= @s test.status.effect_damage
scoreboard players operation @s test.water_damage /= #100 test.constant

scoreboard players operation @s test.wood_damage /= #100 test.constant
scoreboard players operation @s test.wood_damage *= @s test.status.effect_damage
scoreboard players operation @s test.wood_damage /= #100 test.constant

scoreboard players operation @s test.metal_damage /= #100 test.constant
scoreboard players operation @s test.metal_damage *= @s test.status.effect_damage
scoreboard players operation @s test.metal_damage /= #100 test.constant

scoreboard players operation @s test.earth_damage /= #100 test.constant
scoreboard players operation @s test.earth_damage *= @s test.status.effect_damage
scoreboard players operation @s test.earth_damage /= #100 test.constant
