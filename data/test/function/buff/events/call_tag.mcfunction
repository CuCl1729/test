#> test:buff/events/call_tag
# 内部。row.tag が 1b のとき、row.path を #タグとしてマクロ引数付きで呼ぶだけ
# @input
#   macro {path}
# @within function test:buff/events/fire_at

$function #$(path) with storage test: buff_drain.args
