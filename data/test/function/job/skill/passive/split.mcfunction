#> test:job/skill/passive/split
# 大魔導士の分裂弾: 自分の投射の弾が、敵かブロックに当たると (multi_shot + 1) 個に分かれる
# @context プレイヤー
# @within
#   function test:job/recalc_bonus/trait
#   function test:job/recalc_bonus/trait_effect
scoreboard players set @s test.job.split 1
