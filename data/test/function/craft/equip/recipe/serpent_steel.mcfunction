#> test:craft/equip/recipe/serpent_steel
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# 素材 serpent_steel のレシピ(スプレッドシートの「防具工房レシピ」タブ)。スロット10の型紙の部位(loot.equip_part)ごとに作る装備
# @within function test:craft/equip/recipe

execute if data storage test: {loot:{equip_part:"head"}} run return run function test:asset/equip/apply {id:"serpent_helmet"}
execute if data storage test: {loot:{equip_part:"chest"}} run return run function test:asset/equip/apply {id:"serpent_chestplate"}
execute if data storage test: {loot:{equip_part:"legs"}} run return run function test:asset/equip/apply {id:"serpent_leggings"}
execute if data storage test: {loot:{equip_part:"feet"}} run return run function test:asset/equip/apply {id:"serpent_boots"}
