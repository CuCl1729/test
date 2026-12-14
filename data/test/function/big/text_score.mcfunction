#> test:big/text_score
# @s の大きな数のスコア <obj>.hi / .lo を test:big/text の文字(100で割った値、カンマ区切り)にして storage test: <to> に入れる。
# HP・MPなどを見せるときはこれを通す(見せ方を変えるときは test:big/text の1か所で済む)
# @context スコアの持ち主
# @input
#   macro {obj, to}
#       obj: スコアの名前(.hi / .lo を付けない)/ to: 入れる storage test: の中の場所
# @within
#   function test:battle/ui/target_display_line
#   function test:debug/inspect/show
#   function test:debug/trace/battle/turn_start
#   function test:debug/trace/damage/result
#   function test:ui/status/check
#   function test:ui/status/give_book
$execute store result score #a test.big.hi run scoreboard players get @s $(obj).hi
$execute store result score #a test.big.lo run scoreboard players get @s $(obj).lo
function test:big/text
$data modify storage test: $(to) set from storage test: big.text
