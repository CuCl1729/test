#> test:smith/modify/element
# 武器のダメージの属性を全部この属性1つにし、各項目(atk・hp_max・def・base)は
# 今のどの属性のものより大きい方を引き継ぐ。属性が無い(杖など)・もうその属性だけのときは断る
# @input
#   macro {element}
#       変える属性
# @within function test:smith/modify/by
execute unless data storage test: smith.cd.damage run return run function test:smith/refuse {msg:"属性が無い"}
scoreboard players set #sm_n test.temporary 0
execute if data storage test: smith.cd.damage.physics run scoreboard players add #sm_n test.temporary 1
execute if data storage test: smith.cd.damage.fire run scoreboard players add #sm_n test.temporary 1
execute if data storage test: smith.cd.damage.water run scoreboard players add #sm_n test.temporary 1
execute if data storage test: smith.cd.damage.wood run scoreboard players add #sm_n test.temporary 1
execute if data storage test: smith.cd.damage.metal run scoreboard players add #sm_n test.temporary 1
execute if data storage test: smith.cd.damage.earth run scoreboard players add #sm_n test.temporary 1
$execute if score #sm_n test.temporary matches 1 if data storage test: smith.cd.damage.$(element) run return run function test:smith/refuse {msg:"もうその属性"}

scoreboard players set #sm_atk test.temporary -1
scoreboard players set #sm_hp test.temporary -1
scoreboard players set #sm_def test.temporary -1
scoreboard players set #sm_base test.temporary -1
function test:smith/modify/el_max {el:"physics"}
function test:smith/modify/el_max {el:"fire"}
function test:smith/modify/el_max {el:"water"}
function test:smith/modify/el_max {el:"wood"}
function test:smith/modify/el_max {el:"metal"}
function test:smith/modify/el_max {el:"earth"}
data modify storage test: smith.nd set value {}
execute if score #sm_atk test.temporary matches 0.. store result storage test: smith.nd.atk int 1 run scoreboard players get #sm_atk test.temporary
execute if score #sm_hp test.temporary matches 0.. store result storage test: smith.nd.hp_max int 1 run scoreboard players get #sm_hp test.temporary
execute if score #sm_def test.temporary matches 0.. store result storage test: smith.nd.def int 1 run scoreboard players get #sm_def test.temporary
execute if score #sm_base test.temporary matches 0.. store result storage test: smith.nd.base int 1 run scoreboard players get #sm_base test.temporary
data modify storage test: smith.cd.damage set value {}
$data modify storage test: smith.cd.damage.$(element) set from storage test: smith.nd
scoreboard players set #sm_ok test.temporary 1
