#> test:smith/fuse/special/find
# 特殊合成(asset.fusions。シートの「特殊合成」タブ)のうち、2本(smith.cd と smith.bd)で成り立つ最初の1つを smith.fu に置く。
# 武器の組は合っていて改造だけ足りないものがあれば、そのヒントを smith.hint に置く
# @within
#   function test:smith/fuse
#   function test:smith/fuse/special/find

execute unless data storage test: smith.fq[0] run return 0
execute if data storage test: smith.fu run return 0
data modify storage test: smith.f set from storage test: smith.fq[0]
data remove storage test: smith.fq[0]
function test:smith/fuse/special/one with storage test: smith.f
function test:smith/fuse/special/find
