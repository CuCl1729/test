#> test:buff/runtime/dispatch
# 内部。
# 純粋な台帳の遷移を候補の台帳に対して走らせる
# @input
#   macro {op}
#       白名簿を通った操作名
# @within function test:buff/runtime/operate
$function test:buff/ledger/$(op) with storage test: buff_ledger.arg
