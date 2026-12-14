#> test:debug/trace/battle/turn_start
# @context 手番が回ってきたエンティティ(test:battle/turn_start_actorから)
# @within function test:battle/turn_start_actor

function test:big/text_score {obj:"test.status.hp",to:"debug_trace.hp"}
function test:big/text_score {obj:"test.status.hp_max",to:"debug_trace.hp_max"}
function test:big/text_score {obj:"test.status.mp",to:"debug_trace.mp"}
tellraw @a [{text:"[戦闘] ",color:aqua},{text:"手番: ",color:gray},{selector:"@s"},{text:" (順番 ",color:gray},{score:{name:"@s",objective:"test.battle.turn_order"},color:white},{text:") HP ",color:gray},{storage:"test:",nbt:"debug_trace.hp",interpret:true,color:white},{text:"/",color:gray},{storage:"test:",nbt:"debug_trace.hp_max",interpret:true,color:white},{text:" MP ",color:gray},{storage:"test:",nbt:"debug_trace.mp",interpret:true,color:white}]
