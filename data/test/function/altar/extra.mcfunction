#> test:altar/extra
# 追加の捧げ物(altar_work.q)を順に見て #altar_lv を上げる。レベル100に届く数までしか使わない
# @within
#   function test:altar/extra
#   function test:altar/offer
execute unless data storage test: altar_work.q[0] run return 0
execute store result score #altar_per test.temporary run data get storage test: altar_work.q[0].lv
scoreboard players set #altar_want test.temporary 99
scoreboard players operation #altar_want test.temporary -= #altar_lv test.temporary
scoreboard players operation #altar_want test.temporary += #altar_per test.temporary
scoreboard players operation #altar_want test.temporary /= #altar_per test.temporary
function test:altar/pick with storage test: altar_work.q[0]
scoreboard players operation #altar_got test.temporary *= #altar_per test.temporary
scoreboard players operation #altar_lv test.temporary += #altar_got test.temporary
execute if score #altar_lv test.temporary matches 101.. run scoreboard players set #altar_lv test.temporary 100
data remove storage test: altar_work.q[0]
function test:altar/extra
