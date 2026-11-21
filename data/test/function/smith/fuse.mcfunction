#> test:smith/fuse
# 合成モードのボタンが取られたとき。スロット10の武器をスロット9の武器に合わせる。
# 見た目は1本目のまま、名前は「1本目・2本目」。数値は項目ごとに高い方(test:smith/fuse_*)。
# バニラの経験値レベル(定数 fuse_xp_levels)を払い、2本目は無くなる。先に1本目を書き換えてから2本目を消し、経験値は最後に払う
# @context 鍛冶台のマーカー(at 樽)
# @within function test:station/**
function test:smith/button_fuse with storage test: asset.config
data remove storage test: smith
execute unless data block ~ ~ ~ Items[{Slot:9b}].components."minecraft:custom_data".base_status run return run function test:smith/refuse {msg:"武器を2本置いてください"}
execute unless data block ~ ~ ~ Items[{Slot:10b}].components."minecraft:custom_data".base_status run return run function test:smith/refuse {msg:"武器を2本置いてください"}
execute store result score #sm_ok test.temporary run function test:smith/fuse_cost with storage test: asset.config
execute if score #sm_ok test.temporary matches 0 run return run data remove storage test: smith

data modify storage test: smith.a set from block ~ ~ ~ Items[{Slot:9b}]
data modify storage test: smith.b set from block ~ ~ ~ Items[{Slot:10b}]
function test:smith/read {key:"b"}
data modify storage test: smith.bd set from storage test: smith.cd
function test:smith/read {key:"a"}

function test:smith/fuse_main {key:"base_status",extra:"base_extra"}
function test:smith/fuse_main {key:"status_bonus",extra:"bonus_extra"}
function test:smith/fuse_max {key:"level"}
function test:smith/fuse_max {key:"max_level"}
function test:smith/fuse_max {key:"rare"}
function test:smith/fuse_max {key:"tier"}
function test:smith/fuse_max {key:"magic_damage_bonus"}
function test:smith/fuse_weapon
function test:smith/fuse_damage
function test:smith/fuse_substats
function test:smith/fuse_specials
function test:smith/fuse_enchants
function test:smith/fuse_name

function test:smith/write
data modify block ~ ~ ~ Items[{Slot:9b}] set from storage test: loot.item
data remove block ~ ~ ~ Items[{Slot:10b}]
function test:smith/fuse_pay with storage test: asset.config
playsound minecraft:block.anvil.use block @a[distance=..8] ~ ~ ~ 1 1
data remove storage test: smith
