#> test:consumable/dispatch
# test:consumable/effect/<kind> に consumable_work.effect.params をマクロ引数として渡す
# (効果を増やすときは effect/<kind> と、説明文の lore/<kind> を1つずつ書き、スプレッドシートの「効果」にその名前を書く)
# @context 使う人
# @input
#   macro {kind}
#       効果の種類
# @within function test:consumable/use

$function test:consumable/effect/$(kind) with storage test: consumable_work.effect.params
