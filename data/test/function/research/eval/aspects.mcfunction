#> test:research/eval/aspects
# 研究で払う相を lore に足し、足りなければ作れない印を付ける
# @context プレイヤー
# @within function test:research/eval

execute unless data storage test: research_work.def.aspects[0] run return 0
data modify storage test: aspect_work.q set from storage test: research_work.def.aspects
function test:aspect/need/add_loop
data modify storage test: aspect_work.cq set from storage test: research_work.def.aspects
function test:aspect/need/check
data modify storage test: research_work.lore append from storage test: aspect_work.lines[]
execute if score #asp_ok test.temporary matches 1 run return 0
scoreboard players set #rs_ok test.temporary 0
execute if data storage test: research_work{missing:""} run data modify storage test: research_work.missing set from storage test: aspect_work.missing
