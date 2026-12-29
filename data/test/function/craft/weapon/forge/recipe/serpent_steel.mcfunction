#> test:craft/weapon/forge/recipe/serpent_steel
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# 素材 serpent_steel のレシピ(スプレッドシートの「鍛冶場レシピ」タブ)。スロット10の触媒(catalyst_kind)ごとに作る武器
# @within function test:craft/weapon/forge/recipe

execute if data storage test: {loot:{catalyst_kind:"none"}} run function test:asset/weapon/sword/apply {material:"serpent_sword"}
