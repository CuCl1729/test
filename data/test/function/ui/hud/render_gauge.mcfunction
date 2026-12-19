#> test:ui/hud/render_gauge
# ゲージ(今の値の割合で塗る)と「今/最大」の数字を作り、oh_my_dat の test.hud.part.<id> に置く
# @context プレイヤー(oh_my_dat はこのプレイヤーを指していること)
# @input
#   macro {id, kind, stat, max, color, icon, hide, frame}
#       HUD の宣言
# @within function test:ui/hud/check
$execute store result score #hp_c test.big.hi run scoreboard players get @s test.status.$(stat).hi
$execute store result score #hp_c test.big.lo run scoreboard players get @s test.status.$(stat).lo
$execute store result score #hp_m test.big.hi run scoreboard players get @s test.status.$(max).hi
$execute store result score #hp_m test.big.lo run scoreboard players get @s test.status.$(max).lo
scoreboard players set #hp_digits test.temporary 2
scoreboard players set #hp_ratio test.temporary 0
function test:status/ratio
# 塗り = 割合(%) × (段数 − 1) ÷ 100。0 より多く残っていれば少なくとも1ドット塗る
execute store result score #hud_lv test.temporary run data get storage test: asset.hud_glyph.levels
scoreboard players remove #hud_lv test.temporary 1
scoreboard players operation #hud_max test.temporary = #hud_lv test.temporary
scoreboard players operation #hud_lv test.temporary *= #hp_ratio test.temporary
scoreboard players operation #hud_lv test.temporary /= #100 test.constant
scoreboard players operation #hud_lv test.temporary < #hud_max test.temporary
execute if score #hud_lv test.temporary matches ..0 run scoreboard players set #hud_lv test.temporary 0
execute if score #hud_lv test.temporary matches 0 if score #hp_c test.big.hi matches 1.. run scoreboard players set #hud_lv test.temporary 1
execute if score #hud_lv test.temporary matches 0 if score #hp_c test.big.hi matches 0 if score #hp_c test.big.lo matches 1.. run scoreboard players set #hud_lv test.temporary 1
data modify storage test: hud_work.part set value []
$data modify storage test: hud_work.part append from storage test: asset.hud_t.$(id).bar
$data modify storage test: hud_work.g set value {color:"$(color)"}
execute store result storage test: hud_work.g.n int 1 run scoreboard players get #hud_lv test.temporary
function test:ui/hud/gauge_glyph with storage test: hud_work.g
# 今の値は斜線の左へ右詰め、最大値は右へ左詰め
scoreboard players operation #a test.big.hi = #hp_c test.big.hi
scoreboard players operation #a test.big.lo = #hp_c test.big.lo
function test:big/text_int
data modify storage test: hud_work.s set from storage test: big.text
$data modify storage test: hud_work.slots set from storage test: asset.hud_t.$(id).l
function test:ui/hud/digits_right
$data modify storage test: hud_work.part append from storage test: asset.hud_t.$(id).slash
data modify storage test: hud_work.part[-1].text set from storage test: asset.hud_glyph.ch."/"
scoreboard players operation #a test.big.hi = #hp_m test.big.hi
scoreboard players operation #a test.big.lo = #hp_m test.big.lo
function test:big/text_int
data modify storage test: hud_work.s set from storage test: big.text
$data modify storage test: hud_work.slots set from storage test: asset.hud_t.$(id).r
function test:ui/hud/digits_left
execute unless data storage test: hud_work{frame:""} run function test:ui/hud/render_frame with storage test: hud_work.list[0]
$data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.hud.part.$(id) set from storage test: hud_work.part
