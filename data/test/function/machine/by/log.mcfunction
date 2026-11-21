#> test:machine/by/log
# @input
#   macro {key, material, roll, chance, result}
#       副産物の抽選結果
# @within function test:machine/by/log_prepare

$function test:debug/log {msg:"$(key) $(material): $(roll) / $(chance)% → $(result)"}
