#> test:battle/enemy_ai/gimmick/curse
# 対象(one=乱数で選んだ1人 / all=全員)。プレイヤーにデバフをかける
# @context 手番の敵
# @input
#   macro {buff, stacks, chance, target}
#       プレイヤーに付けるバフ・段数・確率(%)・
# @public

tellraw @a[distance=..64] ["",{selector:"@s"},{text:" は呪いをかけた！",color:dark_purple}]

$data modify storage test: buff_work.pending set value [{id:"$(buff)",stacks:$(stacks),chance:$(chance)}]
scoreboard players operation #target_battle test.battle.id = @s test.battle.id
function test:buff/from/live
$function test:battle/enemy_ai/part/target_$(target) {fn:"curse_hit"}
function test:buff/from/end

function test:battle/turn_end
