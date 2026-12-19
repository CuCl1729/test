#> test:ui/hud/frame_level
# 内部。最大より少ないときの枠の長さ = 割合(%) × (段数 − 1) ÷ 100(1 から 段数 − 1)
# @context プレイヤー
# @within function test:ui/hud/render_frame
scoreboard players set #hp_digits test.temporary 2
scoreboard players set #hp_ratio test.temporary 0
function test:status/ratio
scoreboard players remove #hud_lv test.temporary 1
scoreboard players operation #hud_max test.temporary = #hud_lv test.temporary
scoreboard players operation #hud_lv test.temporary *= #hp_ratio test.temporary
scoreboard players operation #hud_lv test.temporary /= #100 test.constant
scoreboard players operation #hud_lv test.temporary < #hud_max test.temporary
execute if score #hud_lv test.temporary matches ..0 run scoreboard players set #hud_lv test.temporary 1
