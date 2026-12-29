#> test:altar/watch
# 祭壇で呼んだ敵を片付ける(報酬なし)。test:turn に残るのは戦闘に勝てなかったときだけなので、すぐ消す。
# test:action では、近く(32)に誰もいない時間が altar_leave 秒に届いたら消す
# @context 祭壇で呼んだ、戦闘中でない敵(at @s)
# @within function test:spawn/tick_second
execute if dimension test:turn run return run function test:spawn/discard
execute store result score #altar_leave test.temporary run data get storage test: asset.config.altar_leave 20
scoreboard players operation #altar_gone test.temporary = #spawn_now test.temporary
scoreboard players operation #altar_gone test.temporary -= @s test.altar.near
execute if score #altar_gone test.temporary >= #altar_leave test.temporary run return run function test:spawn/discard
execute if entity @a[distance=..32,gamemode=!spectator] run scoreboard players operation @s test.altar.near = #spawn_now test.temporary
