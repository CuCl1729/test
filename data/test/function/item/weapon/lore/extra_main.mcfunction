#> test:item/weapon/lore/extra_main
# @macro list: base_extra / bonus_extra, sign: その符号。鍛冶台の合成で増えた種類の違う基礎ステ・ボーナスを、
# メインステータスと同じ行の形で1件ずつ描く
$data modify storage test: lore_work.extra_q set from storage test: lore_work.data.$(list)
$data modify storage test: lore_work.extra_sign set value "$(sign)"
function test:item/weapon/lore/extra_main_loop
