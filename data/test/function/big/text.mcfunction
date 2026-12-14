#> test:big/text
# #a を「1,234,567.5」の形の文字にして storage test: big.text に入れる。
# 見せる値は 値÷100(内部は100倍)。小数は2桁までで、末尾の0は省く(説明文の数字と同じ見せ方)
# @within
#   function test:debug/inspect/element
#   function test:debug/inspect/show
#   function test:debug/trace/damage/element
#   function test:debug/trace/damage/result
#   function test:ui/status/check
#   function test:ui/status/give_book
scoreboard players set #big_frac_on test.temporary 1
function test:big/text_body
