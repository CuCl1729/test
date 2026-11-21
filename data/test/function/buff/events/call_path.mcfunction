#> test:buff/events/call_path
# 内部。row.path で指された関数をマクロ引数付きで呼ぶだけ
# @input
#   macro {path}
# @within function test:buff/events/fire_at

$function $(path) with storage test: buff_drain.args
