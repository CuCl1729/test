#> test:machine/shape/loop
# machine_work.shell(asset.machine_shell のコピー)を1か所ずつ判定する
# @context 機械のマーカー
# @within
#   function test:machine/shape/check
#   function test:machine/shape/loop

execute unless data storage test: machine_work.shell[0] run return 0
function test:machine/shape/part with storage test: machine_work.shell[0]
data remove storage test: machine_work.shell[0]
function test:machine/shape/loop
