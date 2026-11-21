#> test:talk/not_ready
# 全員のノードに進もうとしたが、パーティがそろっていない。会話を止める
# @context プレイヤー
# @within
#   function test:talk/generated/node/elder_decide
#   function test:talk/generated/node/elder_forest
#   function test:talk/generated/node/elder_mine

tellraw @s {text:"全員がそろってから",color:"gray"}
function test:talk/end
