#> test:smith/fuse_substats
# サブステを合わせる。同じ種類は値の高い方を(伸びた回数 grow ごと)取り、1本目の種類を先に残して、
# 4つに足りない分を2本目にしかない種類で(2本目の並び順に)埋める
# @within function test:smith/fuse
execute unless data storage test: smith.cd.substatus run data modify storage test: smith.cd.substatus set value []
data modify storage test: smith.sq set value []
execute if data storage test: smith.bd.substatus[0] run data modify storage test: smith.sq set from storage test: smith.bd.substatus
function test:smith/fuse_substats_loop
