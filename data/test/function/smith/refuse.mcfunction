#> test:smith/refuse
# 近くの人に出す(作業域は呼び出し元が片付ける)
# @input
#   macro {msg}
#       断る理由
# @within
#   function test:smith/fuse
#   function test:smith/modify
#   function test:smith/modify/by
#   function test:smith/modify/element
#   function test:smith/modify/regrow
#   function test:smith/modify/special
#   function test:smith/modify/special_up
$tellraw @a[tag=station_user,limit=1] {text:"$(msg)",color:"red"}
