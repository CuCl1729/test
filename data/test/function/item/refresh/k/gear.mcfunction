#> test:item/refresh/k/gear
# 武器・防具・アクセサリー: 今の版まで移し替えて、説明文を作り直す(名前はそのまま)
# @context オーバーワールドの 0 0 0(説明文の数値は @n[tag=text] を通す)
# @within function test:item/refresh/kind

data modify storage test: loot.item set from storage test: item_ref.e.item
function test:item/ver/upgrade
function test:item/weapon/lore/render
return 1
