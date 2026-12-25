#> test:magic/field/spawn
# 実行位置 = 場を出す所。
# 有限の時間だけ残り、一定間隔で円状に効果を出す場を1つ置く。
# 場は「出した元」について動く: 直接唱えたときは持ち主、設置物から起きたときは設置物、
# 飛んでいる弾から起きたときはその弾(持ち主に勝手に付け替えたりはしない)
# @context 持ち主(プレイヤー)
# @within function test:magic/combo/behavior/field
scoreboard players operation #field_owner test.temporary = @s OhMyDatID

# 同時に存在できる数の上限(つなぎ「一定間隔」の max_alive)。達していたら新しくは出さない
function test:magic/cont/cap
execute if score #cont_over test.temporary matches 1 run return 0
execute unless function test:magic/root/commit run return 0

summon armor_stand ~ ~ ~ {Tags:["magic_field","field_new"],Marker:1b,Invisible:1b,NoGravity:1b,Invulnerable:1b,Small:1b,data:{members:[]}}

data modify entity @n[type=armor_stand,tag=field_new] data.field set from storage test: magic.player

scoreboard players operation @n[type=armor_stand,tag=field_new] test.owner = #field_owner test.temporary
execute store result score @n[type=armor_stand,tag=field_new] test.magic_uid run data get storage test: magic.player.uid

# この場だけを指す通し番号。掛けたバフを「この場のぶん」としてバフ側に持たせるのに使う
# (別の場が同じidのバフを掛けていても混ざらない)
scoreboard players add #eid test.time 1
scoreboard players operation @n[type=armor_stand,tag=field_new] test.magic.eid = #eid test.time
execute store result score @n[type=armor_stand,tag=field_new] test.device.life run data get storage test: magic.player.continuous.duration 20
scoreboard players set @n[type=armor_stand,tag=field_new] test.device.timer 0

# ダメージは出たときの持ち主の値で固定する(弾・自動ビームと同じ)
function test:damage/set/copy {from:"@s",to:"@n[type=armor_stand,tag=field_new]"}
scoreboard players operation @n[type=armor_stand,tag=field_new] test.status.crit_rate = @s test.status.crit_rate
scoreboard players operation @n[type=armor_stand,tag=field_new] test.status.crit_damage = @s test.status.crit_damage

# 発生源に乗せる(設置物・弾・自分に付いて回る印)。無ければ持ち主について動く
execute if entity @e[tag=chain_carrier] unless data storage test: magic.player.fixed_origin run tag @n[type=armor_stand,tag=field_new] add field_parented
execute if entity @e[tag=chain_carrier] unless data storage test: magic.player.fixed_origin run ride @n[type=armor_stand,tag=field_new] mount @e[tag=chain_carrier,limit=1]
execute unless entity @e[tag=chain_carrier] unless data storage test: magic.player.fixed_origin run tag @n[type=armor_stand,tag=field_new] add field_follow_owner

execute if data storage test: magic.player.root as @n[type=armor_stand,tag=field_new] run function test:magic/root/retain with storage test: magic.player.root

# 一定間隔のつなぎが続くなら、場が発生源になる(test:magic/field/periodic)
data remove storage test: chain_work.peek
data modify storage test: chain_work.peek set from storage test: magic.player.chain[0]
execute if data storage test: chain_work{peek:{link:"periodic"}} run function test:magic/field/periodic/setup
tag @n[type=armor_stand,tag=field_new] remove field_new
