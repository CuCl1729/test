#> test:magic/crafter/failure
# 魔法作成失敗時の演出
# @context クラフター本体（アーマースタンド）
# @within function test:magic/crafter/click_craft

playsound minecraft:block.barrel.close master @a[distance=..6] ~ ~ ~ 1 0.6

tellraw @a[distance=..6] [{text:"魔法の作成に失敗した…素材を確認してください",color:gray}]
