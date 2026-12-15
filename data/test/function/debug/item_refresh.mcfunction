#> test:debug/item_refresh
# 持ち物とエンダーチェストを、版にかかわらず今の形に作り直す
# @context 操作したプレイヤー
# @within function test:debug/menu/page/item

scoreboard players set #iv_force test.temporary 1
function test:item/refresh/run {ender:1}
scoreboard players set #iv_force test.temporary 0
function test:debug/menu/done {msg:"作り直した",page:"/page/item"}
