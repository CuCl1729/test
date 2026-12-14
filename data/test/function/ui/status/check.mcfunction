#> test:ui/status/check
# @context ステータスを確認したいプレイヤー
# @within function test:trigger/right_click/mainhand

tellraw @s [{text:"==== ステータス ====",color:gold}]
tellraw @s ["",{text:"Lv.",color:gray},{score:{name:"@s",objective:"test.status.level"},color:aqua},{text:"  EXP:",color:gray},{score:{name:"@s",objective:"test.status.exp"},color:aqua},{text:"  SP:",color:gray},{score:{name:"@s",objective:"test.status.skill_point"},color:aqua}]
function test:big/text_score {obj:"test.status.hp",to:"ui_status.hp"}
function test:big/text_score {obj:"test.status.hp_max",to:"ui_status.hp_max"}
tellraw @s ["",{text:"HP: ",color:red},{storage:"test:",nbt:"ui_status.hp",interpret:true,color:white},{text:"/",color:gray},{storage:"test:",nbt:"ui_status.hp_max",interpret:true,color:white}]
function test:big/text_score {obj:"test.status.mp",to:"ui_status.mp"}
function test:big/text_score {obj:"test.status.mp_max",to:"ui_status.mp_max"}
tellraw @s ["",{text:"MP: ",color:aqua},{storage:"test:",nbt:"ui_status.mp",interpret:true,color:white},{text:"/",color:gray},{storage:"test:",nbt:"ui_status.mp_max",interpret:true,color:white}]
execute store result score #a test.big.hi run scoreboard players get @s test.status.atk.hi
execute store result score #a test.big.lo run scoreboard players get @s test.status.atk.lo
function test:big/text
data modify storage test: ui_status.atk set from storage test: big.text
execute store result score #a test.big.hi run scoreboard players get @s test.status.def.hi
execute store result score #a test.big.lo run scoreboard players get @s test.status.def.lo
function test:big/text
tellraw @s ["",{text:"ATK: ",color:gold},{storage:"test:",nbt:"ui_status.atk",interpret:true,color:white},{text:"  DEF: ",color:gold},{storage:"test:",nbt:"big.text",interpret:true,color:white}]
tellraw @s ["",{text:"会心率: ",color:light_purple},{score:{name:"@s",objective:"test.status.crit_rate"},color:white},{text:"  会心Dmg: ",color:light_purple},{score:{name:"@s",objective:"test.status.crit_damage"},color:white}]
