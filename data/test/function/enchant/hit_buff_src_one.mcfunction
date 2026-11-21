#> test:enchant/hit_buff_src_one
# @s = 相手。@macro id / stacks / chance / key: 1件。もうそのキーのぶんがあれば抽選せずに時間だけ保つ。
# 無ければ確率(rng buff_chance)で付ける。継続時間はそのバフの定義の時間
$execute unless data storage test: asset.buff.types[{id:"$(id)"}] run return 0
function #oh_my_dat:please
$execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.buff_state.ledger[{id:"$(id)"}].units[{src:"$(key)"}] run return run function test:enchant/hit_buff_src_put with storage test: ench_hit.b
scoreboard players set #en_roll test.temporary 0
execute store result score #en_roll test.temporary run function test:rng/roll {key:"buff_chance",min:1,max:100}
$execute if score #en_roll test.temporary matches ..$(chance) run function test:enchant/hit_buff_src_put with storage test: ench_hit.b
