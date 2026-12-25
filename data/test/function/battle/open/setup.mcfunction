#> test:battle/open/setup
# $(arena)=使用エリア番号 $(x)(y)(z)=そのエリアの座標
# @context 戦闘のきっかけとなったエンティティ(ターン制マップ側)
# @input
#   macro {arena, x, y, z}
# @within function test:battle/start

$scoreboard players operation #arena_$(arena) test.arena.occupied = #battle test.battle.next_id
$execute if score #log_battle test.debug.enabled matches 1 run function test:debug/trace/battle/setup {arena:$(arena)}

# このアリーナ番号に紐づく古い入り口マーカーが掃除しきれず残っていることがあるため、
# 新規セットアップの直前に必ず削除しておく(複数マーカーが混在してIDを取り違えるバグの対策)
$execute in test:turn as @e[tag=battle_entrance] if score @s test.battle.arena matches $(arena) run kill @s

# 入り口マーカー(ターン制マップに残る。乱入時はこれを攻撃する)
summon marker ~ ~ ~ {Tags:[battle_entrance]}
scoreboard players operation @e[tag=battle_entrance,sort=nearest,limit=1] test.battle.id = #battle test.battle.next_id
$scoreboard players set @e[tag=battle_entrance,sort=nearest,limit=1] test.battle.arena $(arena)

# エリア側マーカー(実際のターン管理はこちら)
$execute positioned $(x) $(y) $(z) in test:arena run function test:battle/open/setup_arena_marker
# マーカーにもアリーナ番号を持たせる(手番を飛ばした結果などで、マーカーを@sにbattle/close/endが呼ばれても枠を空けられるように)
$execute positioned $(x) $(y) $(z) in test:arena run scoreboard players set @e[tag=battle_marker,sort=nearest,limit=1] test.battle.arena $(arena)

# チャンク座標を算出(プレイヤーが実際に戦闘を起こした位置を使うため、参加処理でテレポートする前に行う)
execute store result score #chunk_x test.temporary run data get entity @s Pos[0] 1
execute store result score #chunk_z test.temporary run data get entity @s Pos[2] 1
scoreboard players operation #chunk_x test.temporary /= #16 test.constant
scoreboard players operation #chunk_z test.temporary /= #16 test.constant

$data modify storage test: battle.temporary.x set value $(x)
$data modify storage test: battle.temporary.y set value $(y)
$data modify storage test: battle.temporary.z set value $(z)

# 構造物を先に配置してから参加者をテレポートする(順序が逆だと足場のない空間に転送されて落下してしまう)
# まず汎用構造物を配置(必ず成功する)
execute in test:arena run function test:battle/open/place_default with storage test: battle.temporary

# 該当するゾーンがあれば専用構造物で上書き
execute in test:arena run function #test:battle_zones

function test:battle/join

execute as @a[distance=..8] at @s unless score @s test.battle.id matches 1.. run function test:battle/join
execute as @e[tag=enemy,distance=..8,scores={test.status.alive=1}] at @s unless score @s test.battle.id matches 1.. run function test:battle/join

# ビーム・投射の着弾(hit)で狙われた敵は8ブロックを超えていてもこの戦闘に参加させる。
# enter_arenaはエンティティNBTの帰還座標を使うので、ここで`at @s`してしまうと
# 遠くの対象の位置が「この戦闘の入り口」として記録されてしまう(distance=0..は次元のみ絞り込む)
execute as @e[tag=hit,tag=enemy,distance=0..,scores={test.status.alive=1}] unless score @s test.battle.id matches 1.. run function test:battle/join

scoreboard players set #battle_weather test.temporary 0
execute if predicate test:weather/rain run scoreboard players set #battle_weather test.temporary 1
execute if predicate test:weather/thunder run scoreboard players set #battle_weather test.temporary 2

execute in test:arena run function test:battle/open/apply_weather
