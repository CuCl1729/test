#> test:machine/status/set
# @context 機械の頭上の表示(text_display)
# @input
#   macro {name, label, color, fuel, fluid}
#       名前・状態・状態の色・燃料の回数・液体の文
# @within function test:machine/status

$data modify entity @s text set value {text:"$(name) ",color:"white",extra:[{text:"[$(label)]",color:"$(color)"},{text:" 燃料 $(fuel)$(fluid)",color:"gray"}]}
