#> test:init/asset/machine/stage_one
# 前処理の機械(kind:"pre")だけ、その段階の名前の頭と見た目を登録する
# @input
#   macro {id}
#       機械の種類
# @within function test:init/asset/machine/stage_loop

$execute if data storage test: asset.machine.$(id){kind:"pre"} run function test:init/asset/machine/stage_set with storage test: asset.machine.$(id)
