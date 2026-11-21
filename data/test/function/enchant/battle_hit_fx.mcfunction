#> test:enchant/battle_hit_fx
# @s = ターン制の戦闘で武器が当たった相手(通常攻撃・剣の技)。手番の武器のエンチャント(storage test: battle_ench。
# test:battle/action/attack_resolve と job_skill/sword_cast が置く)の命中時の効果を、攻撃した人を付与者として当てる
execute unless data storage test: battle_ench run return 0
function test:buff/from/push
execute as @e[tag=battle_attacker,type=player,limit=1] run function test:buff/from/set
data modify storage test: buff_from.ench set from storage test: battle_ench
function test:enchant/hit
function test:buff/from/end
