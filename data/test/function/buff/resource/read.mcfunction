#> test:buff/resource/read
# 内部。マクロ {resource:"hp"|"mp"}。@s の今の資源と上限(大きな数)を #br_cur / #br_max(test.big.hi / .lo)へ読む。
# 得点が無い的は0として扱う(store result は走らせた命令が失敗すると0を書く)
# @input
#   macro {resource}
# @within function test:buff/resource/apply

$execute store result score #br_cur test.big.hi run scoreboard players get @s test.status.$(resource).hi
$execute store result score #br_cur test.big.lo run scoreboard players get @s test.status.$(resource).lo
$execute store result score #br_max test.big.hi run scoreboard players get @s test.status.$(resource)_max.hi
$execute store result score #br_max test.big.lo run scoreboard players get @s test.status.$(resource)_max.lo
