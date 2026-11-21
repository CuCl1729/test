#> test:debug/research_knowledge
# 知識を全属性に +10 する
# @context プレイヤー
# @within function test:debug/menu/page/research

function #oh_my_dat:please
data modify storage test: debug_work.kt set from storage test: asset.knowledge_types
function test:debug/research_knowledge_loop
tellraw @s {text:"知識 全属性+10",color:"gray"}
