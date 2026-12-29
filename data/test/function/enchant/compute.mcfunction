#> test:enchant/compute
# ench_work.list = [{id, lv}] から、効果の合計 ench_work.sum を作る(付けたとき・合成でレベルが変わったときに1回だけ。
# 使うときは合計だけを読むので、あとでシートの数値を直しても、もう付いているものは変わらない)。
#   sum = {dmg: 与ダメ+%, mp: MP消費−%, radius: 範囲+(ブロック), targets: 戦闘で余分に当たる数, rate: その倍率(%),
#          range: 射程+(tick), heal: 撃破時に回復する最大HPの%, buff: [{id, stacks, chance}], extra: [{type, amount}]}
# 種類ごとの足し方は enchant/kind/<種類>(シートにない id は飛ばす)
# @within
#   function test:enchant/craft
#   function test:smith/fuse/enchants
#   function test:smith/write/fx
scoreboard players set #en_dmg test.temporary 0
scoreboard players set #en_mp test.temporary 0
scoreboard players set #en_radius test.temporary 0
scoreboard players set #en_targets test.temporary 0
scoreboard players set #en_rate test.temporary 100
scoreboard players set #en_range test.temporary 0
scoreboard players set #en_heal test.temporary 0
data modify storage test: ench_work.sum set value {buff:[],extra:[]}
data modify storage test: ench_work.cq set from storage test: ench_work.list
function test:enchant/compute/loop
# MPの減りは100%で止める(負の消費にしない)
execute if score #en_mp test.temporary matches 101.. run scoreboard players set #en_mp test.temporary 100
execute store result storage test: ench_work.sum.dmg int 1 run scoreboard players get #en_dmg test.temporary
execute store result storage test: ench_work.sum.mp int 1 run scoreboard players get #en_mp test.temporary
execute store result storage test: ench_work.sum.radius int 1 run scoreboard players get #en_radius test.temporary
execute store result storage test: ench_work.sum.targets int 1 run scoreboard players get #en_targets test.temporary
execute store result storage test: ench_work.sum.rate int 1 run scoreboard players get #en_rate test.temporary
execute store result storage test: ench_work.sum.range int 1 run scoreboard players get #en_range test.temporary
execute store result storage test: ench_work.sum.heal int 1 run scoreboard players get #en_heal test.temporary
data remove storage test: ench_work.cq
