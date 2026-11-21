#> test:gather/place/remove
# 見た目(block_display)ごと消す
# @context 採取ポイント(interaction)
# @within
#   function test:gather/egg/remove
#   function test:gather/place/check

execute at @s align xyz run kill @e[type=block_display,tag=gather_display,distance=..0.1]
kill @s
return 1
