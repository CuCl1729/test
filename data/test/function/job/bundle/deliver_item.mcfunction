#> test:job/bundle/deliver_item
# 受け取るプレイヤー
# (tag=skill_bundle_receiver)の位置へ転送し、すぐ拾えるようにする
# @context 0 -64 1にスポーンしたスキルバンドルのアイテムエンティティ
# @within function test:job/bundle/deliver

tp @s @a[tag=skill_bundle_receiver,limit=1]
data modify entity @s PickupDelay set value 0
