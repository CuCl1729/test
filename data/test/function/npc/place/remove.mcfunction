#> test:npc/place/remove
# 同じ所の見た目と一緒に消える
# @context NPC のインタラクション(実行位置も @s)
# @input
#   macro {id}
#       NPC id
# @within function test:npc/place/check

$kill @e[tag=npc_body,tag=npc.$(id),distance=..1]
kill @s
