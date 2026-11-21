#> test:debug/menu/set_log
# @input
#   macro {cat, label, value}
#       ログの種類・表示名・1=オン/0=オフ
# @within function test:debug/menu/log_line

$scoreboard players set #log_$(cat) test.debug.enabled $(value)
$execute if score #log_$(cat) test.debug.enabled matches 1 run function test:debug/menu/done {msg:"$(label)のログをONにしました",page:"/page/log"}
$execute if score #log_$(cat) test.debug.enabled matches 0 run function test:debug/menu/done {msg:"$(label)のログをOFFにしました",page:"/page/log"}
