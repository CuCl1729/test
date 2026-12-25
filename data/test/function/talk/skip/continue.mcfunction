#> test:talk/skip/continue
# @within
#   function test:talk/finish
#   function test:talk/skip
function #oh_my_dat:please
execute unless entity @s[tag=talking] run return run function test:talk/skip/stop
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.talk.next run return run function test:talk/skip/stop
data modify storage test: talk_work.skip set value {npc:"",node:""}
data modify storage test: talk_work.skip.npc set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.talk.npc
data modify storage test: talk_work.skip.node set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.talk.next
function test:talk/skip/go with storage test: talk_work.skip
