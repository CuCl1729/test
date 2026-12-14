#> test:ui/status/check
# @context ステータスを確認したいプレイヤー
# @within function test:trigger/right_click/mainhand

tellraw @s [{text:"==== ステータス ====",color:gold}]
tellraw @s ["",{text:"Lv.",color:gray},{score:{name:"@s",objective:"test.status.level"},color:aqua},{text:"  EXP:",color:gray},{score:{name:"@s",objective:"test.status.exp"},color:aqua},{text:"  SP:",color:gray},{score:{name:"@s",objective:"test.status.skill_point"},color:aqua}]
tellraw @s ["",{text:"HP: ",color:red},{score:{name:"@s",objective:"test.status.hp"},color:white},{text:"/",color:gray},{score:{name:"@s",objective:"test.status.hp_max"},color:white}]
tellraw @s ["",{text:"MP: ",color:aqua},{score:{name:"@s",objective:"test.status.mp"},color:white},{text:"/",color:gray},{score:{name:"@s",objective:"test.status.mp_max"},color:white}]
execute store result score #a test.big.hi run scoreboard players get @s test.status.atk.hi
execute store result score #a test.big.lo run scoreboard players get @s test.status.atk.lo
function test:big/text
data modify storage test: ui_status.atk set from storage test: big.text
execute store result score #a test.big.hi run scoreboard players get @s test.status.def.hi
execute store result score #a test.big.lo run scoreboard players get @s test.status.def.lo
function test:big/text
tellraw @s ["",{text:"ATK: ",color:gold},{storage:"test:",nbt:"ui_status.atk",interpret:true,color:white},{text:"  DEF: ",color:gold},{storage:"test:",nbt:"big.text",interpret:true,color:white}]
tellraw @s ["",{text:"会心率: ",color:light_purple},{score:{name:"@s",objective:"test.status.crit_rate"},color:white},{text:"  会心Dmg: ",color:light_purple},{score:{name:"@s",objective:"test.status.crit_damage"},color:white}]
