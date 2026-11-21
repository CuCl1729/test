#> test:enchant/lore
# storage test: loot.item の説明文の最後に、ench_work.lore_list = [{id, lv}] を1件1行(「威力+ II」)で足す
data modify storage test: ench_work.roman set value ["","I","II","III","IV","V","VI","VII","VIII","IX","X"]
function test:enchant/lore_loop
