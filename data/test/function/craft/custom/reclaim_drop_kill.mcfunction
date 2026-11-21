#> test:craft/custom/reclaim_drop_kill
# まるごと消す
# @context 取り返す落ちているアイテム(数が #cc_left 以下)
# @within function test:craft/custom/reclaim_drop_one

scoreboard players operation #cc_left test.temporary -= #cc_cn test.temporary
kill @s
