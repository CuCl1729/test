#> test:enchant/pay
# at 樽。@macro = asset.config。スロット10の素材と、近くの人のバニラの経験値レベルを払う(test:enchant/cost_check で足りると確かめた後)
$xp add @p[distance=..6] -$(enchant_xp_levels) levels
scoreboard players operation #en_have test.temporary -= #en_need test.temporary
execute if score #en_have test.temporary matches ..0 run data remove block ~ ~ ~ Items[{Slot:10b}]
execute if score #en_have test.temporary matches 1.. store result block ~ ~ ~ Items[{Slot:10b}].count int 1 run scoreboard players get #en_have test.temporary
