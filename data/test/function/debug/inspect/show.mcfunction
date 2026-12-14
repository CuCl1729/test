#> test:debug/inspect/show
# 表示先はdebug_viewerタグの付いたプレイヤー(test:debug/inspect/self・nearestが付ける)
# @context 表示する対象
# @within
#   function test:debug/inspect/nearest
#   function test:debug/inspect/self

tellraw @a[tag=debug_viewer] [{text:"===== ",color:gold},{selector:"@s"},{text:" =====",color:gold}]
function test:big/text_score {obj:"test.status.hp",to:"debug_inspect.hp"}
function test:big/text_score {obj:"test.status.hp_max",to:"debug_inspect.hp_max"}
function test:big/text_score {obj:"test.status.mp",to:"debug_inspect.mp"}
function test:big/text_score {obj:"test.status.mp_max",to:"debug_inspect.mp_max"}
tellraw @a[tag=debug_viewer] [{text:"HP ",color:gray},{storage:"test:",nbt:"debug_inspect.hp",interpret:true,color:white},{text:"/",color:gray},{storage:"test:",nbt:"debug_inspect.hp_max",interpret:true,color:white},{text:"  MP ",color:gray},{storage:"test:",nbt:"debug_inspect.mp",interpret:true,color:white},{text:"/",color:gray},{storage:"test:",nbt:"debug_inspect.mp_max",interpret:true,color:white}]
# 攻撃力と防御力は大きな数なので、見せる文字(100で割った値)にしてから出す
execute store result score #a test.big.hi run scoreboard players get @s test.status.atk.hi
execute store result score #a test.big.lo run scoreboard players get @s test.status.atk.lo
function test:big/text
data modify storage test: debug_inspect.atk set from storage test: big.text
execute store result score #a test.big.hi run scoreboard players get @s test.status.def.hi
execute store result score #a test.big.lo run scoreboard players get @s test.status.def.lo
function test:big/text
tellraw @a[tag=debug_viewer] [{text:"ATK ",color:gray},{storage:"test:",nbt:"debug_inspect.atk",interpret:true,color:white},{text:"  DEF ",color:gray},{storage:"test:",nbt:"big.text",interpret:true,color:white},{text:"  会心率 ",color:gray},{score:{name:"@s",objective:"test.status.crit_rate"},color:white},{text:"/10000  会心ダメージ ",color:gray},{score:{name:"@s",objective:"test.status.crit_damage"},color:white}]
tellraw @a[tag=debug_viewer] [{text:"def.pene ",color:gray},{score:{name:"@s",objective:"test.def.pene"},color:white},{text:"  def.debuff ",color:gray},{score:{name:"@s",objective:"test.def.debuff"},color:white},{text:"  def.coefficient ",color:gray},{score:{name:"@s",objective:"test.def.coefficient"},color:white}]

tellraw @a[tag=debug_viewer] {text:"属性(ダメージ / 耐性 / 貫通 / デバフ / 増加率)",color:gray}
function test:debug/inspect/element {type:"physics",label:"物理"}
function test:debug/inspect/element {type:"fire",label:"火"}
function test:debug/inspect/element {type:"water",label:"水"}
function test:debug/inspect/element {type:"wood",label:"木"}
function test:debug/inspect/element {type:"metal",label:"金"}
function test:debug/inspect/element {type:"earth",label:"土"}

# プレイヤー以外は召喚時の基礎値(バフ前)とdataも出す
execute unless entity @s[type=player] store result score #a test.big.hi run scoreboard players get @s test.status.base.atk.hi
execute unless entity @s[type=player] store result score #a test.big.lo run scoreboard players get @s test.status.base.atk.lo
execute unless entity @s[type=player] run function test:big/text
execute unless entity @s[type=player] run data modify storage test: debug_inspect.atk set from storage test: big.text
execute unless entity @s[type=player] store result score #a test.big.hi run scoreboard players get @s test.status.base.def.hi
execute unless entity @s[type=player] store result score #a test.big.lo run scoreboard players get @s test.status.base.def.lo
execute unless entity @s[type=player] run function test:big/text
execute unless entity @s[type=player] run data modify storage test: debug_inspect.def set from storage test: big.text
execute unless entity @s[type=player] run function test:big/text_score {obj:"test.status.base.hp_max",to:"debug_inspect.base_hp_max"}
execute unless entity @s[type=player] run tellraw @a[tag=debug_viewer] [{text:"基礎値: ATK ",color:gray},{storage:"test:",nbt:"debug_inspect.atk",interpret:true,color:white},{text:"  DEF ",color:gray},{storage:"test:",nbt:"debug_inspect.def",interpret:true,color:white},{text:"  HP最大 ",color:gray},{storage:"test:",nbt:"debug_inspect.base_hp_max",interpret:true,color:white},{text:"  会心率 ",color:gray},{score:{name:"@s",objective:"test.status.base.crit_rate"},color:white},{text:"  会心ダメージ ",color:gray},{score:{name:"@s",objective:"test.status.base.crit_damage"},color:white}]
execute unless entity @s[type=player] run tellraw @a[tag=debug_viewer] [{text:"data: ",color:gray},{nbt:"data",entity:"@s",color:white}]

# バフはOhMyDatの個別ストレージ(test.buff)にある
function #oh_my_dat:please
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.buff[0] run tellraw @a[tag=debug_viewer] [{text:"バフ: ",color:gray},{nbt:"_[-4][-4][-4][-4][-4][-4][-4][-4].test.buff",storage:"oh_my_dat:",color:white}]
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.buff[0] run tellraw @a[tag=debug_viewer] {text:"バフ: なし",color:gray}
