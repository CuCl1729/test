#> test:machine/status_label
# @context 機械のマーカー
# @input
#   macro {name, label, fuel}
#       名前・状態・燃料の回数(ほかのキーも渡ってくるが使わない)
# @within function test:machine/status

$data modify entity @s data.machine.label set value "$(name) [$(label)] 燃料 $(fuel)"
