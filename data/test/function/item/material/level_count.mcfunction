#> test:item/material/level_count
# 抽選した個数 #material_drop に敵のレベルの割合 #drop_pct(%)を掛ける。端数は rng(material_level)で1個増やすか決める。
# shortcut: 1回に渡せるのは1スタック(64個)までなので、それを超えた分は捨てる。もっと要るなら item/material/give を分けて渡す形にする
# @within function test:item/material/roll_drop
scoreboard players operation #material_drop test.temporary *= #drop_pct test.temporary
scoreboard players operation #drop_frac test.temporary = #material_drop test.temporary
scoreboard players operation #drop_frac test.temporary %= #100 test.constant
scoreboard players operation #material_drop test.temporary /= #100 test.constant
execute if score #drop_frac test.temporary matches 1.. store result score #drop_r test.temporary run function test:rng/roll {key:"material_level",min:1,max:100}
execute if score #drop_frac test.temporary matches 1.. if score #drop_r test.temporary <= #drop_frac test.temporary run scoreboard players add #material_drop test.temporary 1
execute if score #material_drop test.temporary matches 65.. run scoreboard players set #material_drop test.temporary 64
