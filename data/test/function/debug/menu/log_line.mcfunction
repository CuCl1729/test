#> test:debug/menu/log_line
# @input
#   macro {cat, label}
#       ログの種類(#log_<cat> test.debug.enabled)と表示名
# @within function test:debug/menu/page/log

$execute if score #log_$(cat) test.debug.enabled matches 1 run function test:debug/menu/btn {label:"$(label): ON",cmd:"function test:debug/menu/set_log {cat:\"$(cat)\",label:\"$(label)\",value:0}"}
$execute unless score #log_$(cat) test.debug.enabled matches 1 run function test:debug/menu/btn {label:"$(label): OFF",cmd:"function test:debug/menu/set_log {cat:\"$(cat)\",label:\"$(label)\",value:1}"}
