#> test:smith/fuse_damage
# 属性ダメージ(damage.<属性>.{atk, hp_max, def, base})を合わせる。両方の属性を持ち、同じ属性は項目ごとに高い方
# @within function test:smith/fuse
execute unless data storage test: smith.bd.damage run return 0
execute unless data storage test: smith.cd.damage run data modify storage test: smith.cd.damage set value {}
function test:smith/fuse_damage_el {el:"physics"}
function test:smith/fuse_damage_el {el:"fire"}
function test:smith/fuse_damage_el {el:"water"}
function test:smith/fuse_damage_el {el:"wood"}
function test:smith/fuse_damage_el {el:"metal"}
function test:smith/fuse_damage_el {el:"earth"}
