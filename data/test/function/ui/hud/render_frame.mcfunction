#> test:ui/hud/render_frame
# ゲージの枠(シールド)。長さは 枠の値 ÷ 最大 で、最大以上なら閉じた枠。0 なら出さない
# @context プレイヤー
# @input
#   macro {id, max, frame}
#       HUD の宣言
# @within function test:ui/hud/render_gauge
$execute store result score #hp_c test.big.hi run scoreboard players get @s test.status.$(frame).hi
$execute store result score #hp_c test.big.lo run scoreboard players get @s test.status.$(frame).lo
execute unless score #hp_c test.big.hi matches 1.. unless score #hp_c test.big.lo matches 1.. run return 0
execute if score #hp_c test.big.hi matches ..-1 run return 0
$execute store result score #hp_m test.big.hi run scoreboard players get @s test.status.$(max).hi
$execute store result score #hp_m test.big.lo run scoreboard players get @s test.status.$(max).lo
execute store result score #hud_lv test.temporary run data get storage test: asset.hud_glyph.levels
scoreboard players operation #a test.big.hi = #hp_c test.big.hi
scoreboard players operation #a test.big.lo = #hp_c test.big.lo
scoreboard players operation #b test.big.hi = #hp_m test.big.hi
scoreboard players operation #b test.big.lo = #hp_m test.big.lo
execute store result score #hud_c test.temporary run function test:big/cmp
execute if score #hud_c test.temporary matches -1 run function test:ui/hud/frame_level
$data modify storage test: hud_work.part append from storage test: asset.hud_t.$(id).frame
data modify storage test: hud_work.g set value {}
execute store result storage test: hud_work.g.n int 1 run scoreboard players get #hud_lv test.temporary
function test:ui/hud/frame_glyph with storage test: hud_work.g
