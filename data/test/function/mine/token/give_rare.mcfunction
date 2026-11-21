#> test:mine/token/give_rare
# #ore_r<レア度> 個の原石(種類は mine_work.give.id)を渡す
# @context プレイヤー
# @input
#   macro {rare}
#       レア度
# @within function test:mine/token/convert_one

$data modify storage test: mine_work.give.rare set value $(rare)
$execute store result storage test: mine_work.give.count int 1 run scoreboard players get #ore_r$(rare) test.temporary
function test:item/ore/give with storage test: mine_work.give
