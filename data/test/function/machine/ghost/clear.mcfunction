#> test:machine/ghost/clear
# この機械のゴーストを全部消す
# @context 機械のマーカー(実行位置は核の中心。#machine_owner = この機械の番号)
# @within
#   function test:machine/broken/run
#   function test:machine/ghost/update

execute as @e[type=block_display,tag=machine_ghost,distance=..4] if score @s test.machine.id = #machine_owner test.temporary run kill @s
return 1
