#> test:battle/action/deal
# #damage を与えて「<攻撃した人><言い方><相手> に<数>ダメージ！」と出し、倒したらそれも出す。
# 範囲攻撃でも、対象ごとに計算して出す
# @context ダメージを受ける対象(1体)
# @input
#   macro {by, verb, verb_color, color}
#       by: 攻撃した人に付けてある一時タグ、color: 数の色
# @within
#   function test:battle/action/attack/hit
#   function test:battle/action/skill_cast/magic_hit
function test:damage/
function test:damage/total
$tellraw @a[distance=..64] ["",{selector:"@e[tag=$(by),limit=1]"},{text:"$(verb)",color:$(verb_color)},{selector:"@s"},{text:" に",color:gray},{storage:"test:",nbt:"big.text",interpret:true,color:$(color)},{text:"ダメージ！",color:gray}]
execute if entity @s[tag=enemy,scores={test.status.alive=0}] run tellraw @a[distance=..64] ["",{selector:"@s"},{text:"を倒した！",color:gold}]
