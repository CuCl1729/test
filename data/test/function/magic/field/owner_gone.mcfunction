#> test:magic/field/owner_gone
# 掛けていたバフを外して終わる
# (設置物は残すが、場は残さないという決まり)
# @context 持ち主が使えない状態になった場
# @within function test:magic/field/tick
tag @a remove magic_owner
function test:magic/field/end
