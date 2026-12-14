#> test:ui/status/magic
# 毎tick、MP(test:big/text の見せ方)とバーンアウトをアクションバーに出す。毎tick動くので、マクロの test:big/text_score は使わない(マクロは呼ぶたびに読み直して重い)
# @within function test:ui/status/
execute store result score #a test.big.hi run scoreboard players get @s test.status.mp.hi
execute store result score #a test.big.lo run scoreboard players get @s test.status.mp.lo
function test:big/text
title @s actionbar [{color:"#01FF08",text:"MP:"},{color:"#01FF08",storage:"test:",nbt:"big.text",interpret:true},{color:red,text:"BurnOut"},{color:aqua,score:{name:"@s",objective:"test.status.burnout"}}]
