#> test:projectile/split/one
# 親の弾を写した子を1発出す。射程は親の半分、飛んだ時間は0から。もう分裂しない(split_child)
# 追尾は当たった敵(homing_skip)を除いて選び直し、つなぎ(chain / uid)・一定間隔・キャストの元帳はそのまま引き継ぐ
# @context 親の投射体
# @input
#   macro {yaw, pitch}
#       子の向き(度)
# @within function test:projectile/split/fan_loop
$execute at @s run summon armor_stand ~ ~ ~ {Tags:[split_new],attributes:[{base:0,id:scale}],Rotation:[$(yaw)f,$(pitch)f]}
data modify entity @n[tag=split_new] Tags append from entity @s Tags[]
tag @n[tag=split_new] remove magic_root_member
tag @n[tag=split_new] remove block
tag @n[tag=split_new] remove block_X
tag @n[tag=split_new] remove block_Y
tag @n[tag=split_new] remove block_Z
tag @n[tag=split_new] add split_child
data modify entity @n[tag=split_new] data set from entity @s data
data remove entity @n[tag=split_new] data.magic_root

scoreboard players operation @n[tag=split_new] test.owner = @s test.owner
scoreboard players operation @n[tag=split_new] test.speed = @s test.speed
scoreboard players operation @n[tag=split_new] test.gravity = @s test.gravity
scoreboard players operation @n[tag=split_new] test.aoe_radius = @s test.aoe_radius
scoreboard players operation @n[tag=split_new] test.device.timer = @s test.device.timer
scoreboard players operation @n[tag=split_new] test.periodic.count = @s test.periodic.count
scoreboard players operation @n[tag=split_new] test.periodic.reduce = @s test.periodic.reduce
scoreboard players operation @n[tag=split_new] test.magic_uid = @s test.magic_uid
scoreboard players operation @n[tag=split_new] test.homing.launch = @s test.homing.launch
scoreboard players operation @n[tag=split_new] test.status.crit_rate = @s test.status.crit_rate
scoreboard players operation @n[tag=split_new] test.status.crit_damage = @s test.status.crit_damage
function test:damage/set/copy {from:"@s",to:"@n[tag=split_new]"}
scoreboard players operation @n[tag=split_new] test.range = @s test.range
scoreboard players operation @n[tag=split_new] test.range /= #2 test.constant
scoreboard players set @n[tag=split_new] test.time 0
scoreboard players set @n[tag=split_new] test.gravity_time 0
scoreboard players operation @n[tag=split_new] test.magic.skip = #split_skip test.temporary

scoreboard players set @n[tag=split_new] test.homing.target 0
execute if data entity @s data.homing as @n[tag=split_new] at @s run function test:magic/homing/acquire with entity @s data.homing
execute if data storage test: split_work.root as @n[tag=split_new] run function test:magic/root/retain with storage test: split_work.root
tag @n[tag=split_new] remove split_new
