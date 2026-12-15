#> test:debug/quest_list_line
# 名前・種類・状態(state / stage / count)と、操作のボタン
# @context プレイヤー
# @input
#   macro {id}
#       クエスト
# @within function test:debug/quest_list_loop

$function test:quest/st_get {id:"$(id)"}
data modify storage test: debug_work.qk set value "サブ"
$execute if data storage test: asset.quest.$(id){main:1b} run data modify storage test: debug_work.qk set value "メイン"
$function test:debug/menu/link {key:"l0",label:"[受ける]",cmd:"function test:debug/quest_op {id:$(id),op:start}"}
data modify storage test: debug_work.link.l0.color set value "green"
$function test:debug/menu/link {key:"l1",label:"[進める]",cmd:"function test:debug/quest_op {id:$(id),op:advance}"}
data modify storage test: debug_work.link.l1.color set value "yellow"
$function test:debug/menu/link {key:"l2",label:"[完了]",cmd:"function test:debug/quest_op {id:$(id),op:complete}"}
data modify storage test: debug_work.link.l2.color set value "gold"
$function test:debug/menu/link {key:"l3",label:"[戻す]",cmd:"function test:debug/quest_op {id:$(id),op:reset}"}
data modify storage test: debug_work.link.l3.color set value "red"
$tellraw @s [{text:" ",color:"white"},{storage:"test:",nbt:"asset.quest.$(id).name",interpret:true,color:"white"},{text:" (",color:"gray"},{storage:"test:",nbt:"debug_work.qk",interpret:true,color:"gray"},{text:") ",color:"gray"},{storage:"test:",nbt:"quest_work.st.state",interpret:true,color:"aqua"},{text:" 段階",color:"gray"},{storage:"test:",nbt:"quest_work.st.stage",color:"aqua"},{text:" 数",color:"gray"},{storage:"test:",nbt:"quest_work.st.count",color:"aqua"},{text:" "},{storage:"test:",nbt:"debug_work.link.l0",interpret:true},{storage:"test:",nbt:"debug_work.link.l1",interpret:true},{storage:"test:",nbt:"debug_work.link.l2",interpret:true},{storage:"test:",nbt:"debug_work.link.l3",interpret:true}]
