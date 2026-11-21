#> test:farm/harvest_log
# @input
#   macro {yield, roll}
#       採れたエッセンスの数と、種の抽選の値
# @within function test:farm/harvest_yield

$function test:debug/log {msg:"魔法作物を収穫した: エッセンス x$(yield) 種の抽選 $(roll)"}
