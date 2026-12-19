#> test:big/cmp
# #a と #b を比べ、#a が小さければ -1、同じなら 0、大きければ 1 を返す。
# 呼ぶ側は execute store result <対象> run function test:big/cmp で受け取る
# @within
#   function test:buff/**
#   function test:equip/**
#   function test:shield/**
#   function test:status/**
#   function test:ui/**
execute if score #a test.big.hi < #b test.big.hi run return -1
execute if score #a test.big.hi > #b test.big.hi run return 1
execute if score #a test.big.lo < #b test.big.lo run return -1
execute if score #a test.big.lo > #b test.big.lo run return 1
return 0
