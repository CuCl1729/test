#> test:big/text_join
# 内部。big.fmt の部品をつないで big.text にする
# @input
#   macro {s, g3, g2, g1, g0, f}
#       符号、3桁ずつの組、小数部
# @within function test:big/text_body
$data modify storage test: big.text set value "$(s)$(g3)$(g2)$(g1)$(g0)$(f)"
