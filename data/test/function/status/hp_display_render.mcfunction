#> test:status/hp_display_render
# #hp_display_visible/#hp_display_filled(test.temporary)と今のHP・最大HP #hp_c / #hp_m(test.big.hi / .lo)は
# 呼び出し元(status/hp_display_tick)が計算済み。前に書いたときと同じ値なら何もしない
# (数を文字にするのとエンティティへの書き込みは重いので、HPが変わったときだけにする)。控えはこのtext_display自身の
# test.hp_display.*(cur / max は .hi / .lo、vis は表示可否)で、バフのアイコンが変わると test:buff/refresh_icons が vis を消す
# @context 敵に騎乗しているtext_display本体
# @within
#   function test:consumable/heal
#   function test:status/hp_display_tick

execute if score @s test.hp_display.vis = #hp_display_visible test.temporary if score @s test.hp_display.cur.hi = #hp_c test.big.hi if score @s test.hp_display.cur.lo = #hp_c test.big.lo if score @s test.hp_display.max.hi = #hp_m test.big.hi if score @s test.hp_display.max.lo = #hp_m test.big.lo run return 0
scoreboard players operation @s test.hp_display.vis = #hp_display_visible test.temporary
scoreboard players operation @s test.hp_display.cur.hi = #hp_c test.big.hi
scoreboard players operation @s test.hp_display.cur.lo = #hp_c test.big.lo
scoreboard players operation @s test.hp_display.max.hi = #hp_m test.big.hi
scoreboard players operation @s test.hp_display.max.lo = #hp_m test.big.lo

execute if score #hp_display_visible test.temporary matches 0 run return run data modify entity @s text set value {text:""}

# 文字は組み立ててから1度で書く(数は test:big/text の見せ方。100で割った値、カンマ区切り)
execute if score #hp_display_filled test.temporary matches 0 run data modify storage test: hp_bar.text set value {text:"",extra:[{text:"",color:"green"},{text:"■■■■■■■■■■",color:"dark_gray"},{text:" "},{text:""},{text:"/"},{text:""}]}
execute if score #hp_display_filled test.temporary matches 1 run data modify storage test: hp_bar.text set value {text:"",extra:[{text:"■",color:"green"},{text:"■■■■■■■■■",color:"dark_gray"},{text:" "},{text:""},{text:"/"},{text:""}]}
execute if score #hp_display_filled test.temporary matches 2 run data modify storage test: hp_bar.text set value {text:"",extra:[{text:"■■",color:"green"},{text:"■■■■■■■■",color:"dark_gray"},{text:" "},{text:""},{text:"/"},{text:""}]}
execute if score #hp_display_filled test.temporary matches 3 run data modify storage test: hp_bar.text set value {text:"",extra:[{text:"■■■",color:"green"},{text:"■■■■■■■",color:"dark_gray"},{text:" "},{text:""},{text:"/"},{text:""}]}
execute if score #hp_display_filled test.temporary matches 4 run data modify storage test: hp_bar.text set value {text:"",extra:[{text:"■■■■",color:"green"},{text:"■■■■■■",color:"dark_gray"},{text:" "},{text:""},{text:"/"},{text:""}]}
execute if score #hp_display_filled test.temporary matches 5 run data modify storage test: hp_bar.text set value {text:"",extra:[{text:"■■■■■",color:"green"},{text:"■■■■■",color:"dark_gray"},{text:" "},{text:""},{text:"/"},{text:""}]}
execute if score #hp_display_filled test.temporary matches 6 run data modify storage test: hp_bar.text set value {text:"",extra:[{text:"■■■■■■",color:"green"},{text:"■■■■",color:"dark_gray"},{text:" "},{text:""},{text:"/"},{text:""}]}
execute if score #hp_display_filled test.temporary matches 7 run data modify storage test: hp_bar.text set value {text:"",extra:[{text:"■■■■■■■",color:"green"},{text:"■■■",color:"dark_gray"},{text:" "},{text:""},{text:"/"},{text:""}]}
execute if score #hp_display_filled test.temporary matches 8 run data modify storage test: hp_bar.text set value {text:"",extra:[{text:"■■■■■■■■",color:"green"},{text:"■■",color:"dark_gray"},{text:" "},{text:""},{text:"/"},{text:""}]}
execute if score #hp_display_filled test.temporary matches 9 run data modify storage test: hp_bar.text set value {text:"",extra:[{text:"■■■■■■■■■",color:"green"},{text:"■",color:"dark_gray"},{text:" "},{text:""},{text:"/"},{text:""}]}
execute if score #hp_display_filled test.temporary matches 10.. run data modify storage test: hp_bar.text set value {text:"",extra:[{text:"■■■■■■■■■■",color:"green"},{text:"",color:"dark_gray"},{text:" "},{text:""},{text:"/"},{text:""}]}
scoreboard players operation #a test.big.hi = #hp_c test.big.hi
scoreboard players operation #a test.big.lo = #hp_c test.big.lo
function test:big/text
data modify storage test: hp_bar.text.extra[3].text set from storage test: big.text
scoreboard players operation #a test.big.hi = #hp_m test.big.hi
scoreboard players operation #a test.big.lo = #hp_m test.big.lo
function test:big/text
data modify storage test: hp_bar.text.extra[5].text set from storage test: big.text

# 乗っている敵の名前(「Lv.N 名前」)を1行目に出す。バニラの名前札はこのバーに隠れるので出していない
data remove storage test: hp_bar.name
execute on vehicle if data entity @s CustomName run data modify storage test: hp_bar.name set from entity @s CustomName
execute if data storage test: hp_bar.name run data modify storage test: hp_bar.text.extra prepend value {text:"\n"}
execute if data storage test: hp_bar.name run data modify storage test: hp_bar.text.extra prepend from storage test: hp_bar.name

# 掛かっているバフ/デバフのアイコンをHPバーの後ろに連結する。組み立て自体は毎tickではなく
# バフが変化したときだけ行い(test:buff/refresh_icons)、結果をこのtext_display自身のNBTに
# 置いてあるので、ここではリストをまとめて足すだけで済む
execute if data entity @s data.buff_icons[0] run data modify storage test: hp_bar.text.extra append from entity @s data.buff_icons[]
data modify entity @s text set from storage test: hp_bar.text
