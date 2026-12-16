#> test:asset/enemy/grow
# レベル2以上の敵の #enemy の数値を、asset.enemy.<id>.growth(1レベルごとの%)× (レベル−1) だけ増やし、HP・MP を最大値にそろえる
# @input
#   macro {id}
#       敵のid
# @within function test:asset/enemy/load
scoreboard players remove #enemy_lv test.temporary 1
$function test:asset/enemy/grow_big {id:"$(id)",key:"hp",obj:"hp_max"}
$function test:asset/enemy/grow_big {id:"$(id)",key:"mp",obj:"mp_max"}
$function test:asset/enemy/grow_big {id:"$(id)",key:"atk",obj:"atk"}
$function test:asset/enemy/grow_big {id:"$(id)",key:"def",obj:"def"}
$function test:asset/enemy/grow_int {id:"$(id)",key:"exp",obj:"test.status.exp"}
$function test:asset/enemy/grow_int {id:"$(id)",key:"vexp",obj:"test.vanilla_exp"}
scoreboard players operation #enemy test.status.hp.hi = #enemy test.status.hp_max.hi
scoreboard players operation #enemy test.status.hp.lo = #enemy test.status.hp_max.lo
scoreboard players operation #enemy test.status.mp.hi = #enemy test.status.mp_max.hi
scoreboard players operation #enemy test.status.mp.lo = #enemy test.status.mp_max.lo
