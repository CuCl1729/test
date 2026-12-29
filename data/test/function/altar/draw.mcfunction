#> test:altar/draw
# 実行位置 = 祭壇の中心。半径 altar_radius までの円を描く。粒の寿命は大きさに比例し、1.0 だと次に描く1秒後までに消えて脈打つ
# @within function test:altar/check
data modify storage test: circle.Command set value "particle minecraft:dust{color:[0.6,0.2,0.9],scale:2.0} ~ ~0.1 ~ 0 0 0 0 1"
data modify storage test: circle.Yaw set value 0.0f
data modify storage test: circle.Pitch set value 0.0f
execute store result score #aoe_ring test.temporary run data get storage test: asset.config.altar_radius
execute summon marker run function test:magic/aoe/scan_rings
