#> test:station/gone/no_barrel
# 壊された樽からは中身がばらまかれるので、UIアイテム(目印 station_ui / button / crafter_ui の付いた物)を
# 拾われる前に消す(プレイヤーが置いた物はそのまま落ちる)。
# breakable なら樽も消してスポーンエッグを返し、マーカーごと消える。それ以外は置き直す
# @context 樽が無くなったステーションのマーカー
# @input
#   macro {id}
#       ステーションの種類
# @within function test:station/tick

# カスタムクラフターの結果の枠のもの(まだ作っていない)も消す
execute if data entity @s data.crafter.show run function test:craft/custom/drop_kill with entity @s data.crafter

kill @e[type=item,distance=..2,nbt={Item:{components:{"minecraft:custom_data":{test:{station_ui:1b}}}}}]
kill @e[type=item,distance=..2,nbt={Item:{components:{"minecraft:custom_data":{test:{button:1b}}}}}]
kill @e[type=item,distance=..2,nbt={Item:{components:{"minecraft:custom_data":{test:{crafter_ui:1b}}}}}]

# 魔法台の右クリックと左クリックを受ける interaction(test:magic/table/tick が置き直す)
kill @e[type=interaction,tag=magic_table_i,distance=..1]

$execute unless data storage test: asset.station.$(id){breakable:1b} run return run function test:station/place

kill @n[type=item,distance=..2,nbt={Item:{id:"minecraft:barrel"}}]
$function test:station/give_egg {id:"$(id)"}
tag @s add kill
