#> test:battle/enemy_ai/gimmick/molt
# 脱皮: 自分の弱体(kind:"debuff")を全部外し、最大HPの percent% 回復する
# @context 手番の敵
# @input
#   macro {percent}
#       回復量(最大HPの何%)
# @within function test:battle/enemy_ai/roll/act_gimmick

tellraw @a[distance=..64] ["",{selector:"@s"},{text:" は脱皮した！",color:dark_purple}]

data modify storage test: enemy_ai_work.molt set value []
data modify storage test: enemy_ai_work.molt append from storage test: asset.buff.types[{kind:"debuff"}]
function test:battle/enemy_ai/part/molt_loop

$function test:battle/enemy_ai/gimmick/heal {percent:$(percent)}
