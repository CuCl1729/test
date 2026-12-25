#> test:damage/pop/set
# @context ポップアップの text_display
# @input
#   macro {text}
#       見せる数(test:big/text_int の文字)
# @within function test:damage/pop/text
$data modify entity @s text set value {text:"",extra:[{text:"$(text)",color:"red"}]}
