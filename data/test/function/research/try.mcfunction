#> test:research/try
# 条件を全部満たしていればスキルポイントを払って研究し、解放のものを全部解放する。結果(足りなければ最初に足りないもの1つ)は
# storage test: ui_work.notice に置く(研究の一覧の上に出る)
# @context 研究の項目をクリックしたプレイヤー
# @input
#   macro {id}
#       研究のid
# @within function test:research/ui/do

function #oh_my_dat:please
$function test:research/eval {id:"$(id)"}
execute if score #rs_done test.temporary matches 1 run return run data modify storage test: ui_work.notice set value {text:"研究済み",color:"gray"}
execute if score #rs_ok test.temporary matches 0 run return run function test:research/try/missing with storage test: research_work
execute store result score #rs_cost test.temporary run data get storage test: research_work.def.cost
# クリエイティブなら払わない
execute if entity @s[gamemode=creative] run scoreboard players set #rs_cost test.temporary 0
scoreboard players operation @s test.status.skill_point -= #rs_cost test.temporary
data modify storage test: aspect_work.cq set from storage test: research_work.def.aspects
function test:aspect/need/pay
$function test:research/grant {id:"$(id)"}
function test:research/try/done with storage test: research_work.def
