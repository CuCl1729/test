#> test:npc/look_at
# 6ブロック以内の一番近いプレイヤーの方に顔を向ける
# @context NPC の見た目(実行位置も @s)
# @within function test:tick

tag @s add npc_looking
rotate @s facing entity @p[distance=..6] eyes
