#> test:mine/token/log
# デバッグ表示に1行出す
# @input
#   macro {id, r1, r5}
#       鉱脈のidと、レア度ごとの個数
#   macro {r2, r3, r4}
# @within function test:mine/token/convert_one

$function test:debug/log {msg:"原石: $(id) 1:$(r1) 2:$(r2) 3:$(r3) 4:$(r4) 5:$(r5)"}
