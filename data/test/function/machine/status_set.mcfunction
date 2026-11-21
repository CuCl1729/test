#> test:machine/status_set
# @context 機械の頭上の表示(text_display)
# @input
#   macro {name, label, color, fuel}
#       名前・状態・状態の色・燃料の回数
# @within function test:machine/status

$data modify entity @s text set value {text:"$(name) ",color:"white",extra:[{text:"[$(label)]",color:"$(color)"},{text:" 燃料 $(fuel)",color:"gray"}]}
