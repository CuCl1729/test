#> test:debug/trace/damage/result
# test:damage/の最後(HP減算後・撃破処理の前)に、ダメージログがオンのときだけ呼ばれる。
# 値はtest:damage/が計算に使ったスコアをそのまま読む(#pene_total/#effective_pene/#def_passなど)
# @context ダメージを受けた対象
# @within function test:damage/

execute if score #crit_hit test.temporary matches 1 run tellraw @a [{text:"[ダメージ] ",color:gold},{selector:"@s"},{text:"  会心 ",color:gray},{score:{name:"#crit_roll",objective:"test.temporary"},color:white},{text:" ≦ ",color:gray},{score:{name:"#damage",objective:"test.status.crit_rate"},color:white},{text:" → 発生",color:yellow}]
execute if score #crit_hit test.temporary matches 0 run tellraw @a [{text:"[ダメージ] ",color:gold},{selector:"@s"},{text:"  会心 ",color:gray},{score:{name:"#crit_roll",objective:"test.temporary"},color:white},{text:" > ",color:gray},{score:{name:"#damage",objective:"test.status.crit_rate"},color:white},{text:" → なし",color:gray}]
# 防御力は大きな数なので、見せる文字(100で割った値)にしてから出す
execute store result score #a test.big.hi run scoreboard players get @s test.status.def.hi
execute store result score #a test.big.lo run scoreboard players get @s test.status.def.lo
function test:big/text
tellraw @a [{text:"  防御: ",color:gray},{text:"DEF "},{storage:"test:",nbt:"big.text",interpret:true,color:white},{text:" / 貫通合計 "},{score:{name:"#pene_total",objective:"test.temporary"},color:white},{text:" / 有効貫通 "},{score:{name:"#effective_pene",objective:"test.temporary"},color:white},{text:"% / 通過倍率 "},{score:{name:"#def_pass",objective:"test.temporary"},color:white},{text:"%"}]
# 属性ごとのダメージは大きな数なので、見せる文字(100で割った値)にしてから出す
function test:debug/trace/damage/element {type:"physics"}
function test:debug/trace/damage/element {type:"fire"}
function test:debug/trace/damage/element {type:"water"}
function test:debug/trace/damage/element {type:"wood"}
function test:debug/trace/damage/element {type:"metal"}
function test:debug/trace/damage/element {type:"earth"}
function test:big/text_score {obj:"test.status.hp",to:"debug_trace.hp"}
function test:big/text_score {obj:"test.status.hp_max",to:"debug_trace.hp_max"}
tellraw @a [{text:"  最終: ",color:gray},{text:"物理 "},{storage:"test:",nbt:"debug_damage.physics",interpret:true,color:white},{text:" 火 "},{storage:"test:",nbt:"debug_damage.fire",interpret:true,color:white},{text:" 水 "},{storage:"test:",nbt:"debug_damage.water",interpret:true,color:white},{text:" 木 "},{storage:"test:",nbt:"debug_damage.wood",interpret:true,color:white},{text:" 金 "},{storage:"test:",nbt:"debug_damage.metal",interpret:true,color:white},{text:" 土 "},{storage:"test:",nbt:"debug_damage.earth",interpret:true,color:white},{text:" → HP "},{storage:"test:",nbt:"debug_trace.hp",interpret:true,color:white},{text:"/"},{storage:"test:",nbt:"debug_trace.hp_max",interpret:true,color:white}]
