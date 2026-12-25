#> test:talk/btn/show
# @context プレイヤー
# @input
#   macro {v, label}
#       ボタンの値とラベル
# @within
#   function test:talk/btn
#   function test:talk/skip/button

$tellraw @s {text:"[$(label)]",color:"aqua",hover_event:{action:"show_text",value:{text:"$(label)",color:"gray"}},click_event:{action:"run_command",command:"/trigger test.talk set $(v)"}}
