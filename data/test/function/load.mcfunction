#> test:load
# @within tag/function minecraft:load

function test:init/
function oh_my_dat:sys/load
# 大きな数にする前の得点を移す(下の組み直しが、移す前の部品で最大HPを低く出してHPを切り詰めないよう先に行う)
function test:big/migrate/tick
# 職業のボーナス(成長・取得済みのパッシブ)を、今いる人の保存済みの状態から組み直す(シートの値の変更も反映する)
execute as @a run function test:job/refresh_bonus
execute as @a run function test:job/advancement/sync
# 古い版の持ち物とエンダーチェストを今の版にする
execute as @a run function test:item/refresh/run {ender:1}
