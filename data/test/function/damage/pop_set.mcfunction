#> test:damage/pop_set
# @context ポップアップの text_display
# @input
#   macro {text}
#       見せる数(test:big/text_int の文字)
# @within function test:damage/pop_text
$data modify entity @s text set value {text:"",extra:[{text:"$(text)",color:"red"}]}
