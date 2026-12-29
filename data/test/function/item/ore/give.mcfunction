#> test:item/ore/give
# インベントリに直接渡す
# (test:item/material/give と同じ渡し方。test:loot/give は tooltip_display を足して重ならなくなるので通さない)。
# 1スタック(64個)ずつ渡し、持ち物がいっぱいで入りきらなかった分は足元に落とす(loot give はあふれた分を消すため)
# @context 受け取るプレイヤー
# @input
#   macro {id, rare, count}
#       原石の種類・レア度・個数
# @within
#   function test:debug/give_ore
#   function test:debug/recipe_materials_ore
#   function test:mine/token/give_rare

$scoreboard players set #ore_give_left test.temporary $(count)
$function test:item/ore/give_chunk {id:"$(id)",rare:$(rare)}
