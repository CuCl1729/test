#> test:smith/refuse
# 近くの人に出す(作業域は呼び出し元が片付ける)
# @input
#   macro {msg}
#       断る理由
# @within
#   function test:smith/fuse
#   function test:smith/mod_element
#   function test:smith/mod_regrow
#   function test:smith/mod_special
#   function test:smith/modify
#   function test:smith/modify_by
#   function test:smith/special_up
$tellraw @a[tag=station_user,limit=1] {text:"$(msg)",color:"red"}
