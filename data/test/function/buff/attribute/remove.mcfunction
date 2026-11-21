#> test:buff/attribute/remove
# test:buff/attribute/addで入れた自分の修飾子だけを外す(終了イベントから呼ぶ)
# @context バフ保持者
# @input
#   macro {attribute, modifier}
#       属性id / modifier: 自分の修飾子id
# @within
#   function test:buff/native/reconcile
#   function test:buff/on/expire/jump_up
#   function test:buff/on/expire/speed_up

$attribute @s $(attribute) modifier remove $(modifier)
