#> test:aspect/start
# 相の量を用意する(1人1回)。基本の相を aspect_start(定数)ずつ、混ぜた相を 0 にし、前の版の「知識」を同じ名前の相に移す(物理は金へ)
# @context プレイヤー
# @within function test:tick

function #oh_my_dat:please
data modify storage test: aspect_work.q set from storage test: asset.aspects
execute store result score #asp_start test.temporary run data get storage test: asset.config.aspect_start
function test:aspect/start/loop
function test:aspect/start/old {from:"physics",to:"metal"}
function test:aspect/start/old {from:"fire",to:"fire"}
function test:aspect/start/old {from:"water",to:"water"}
function test:aspect/start/old {from:"wood",to:"wood"}
function test:aspect/start/old {from:"metal",to:"metal"}
function test:aspect/start/old {from:"earth",to:"earth"}
data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.research.knowledge
scoreboard players set @s test.aspect.ready 1
