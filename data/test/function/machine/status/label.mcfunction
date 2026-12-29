#> test:machine/status/label
# @context 機械のマーカー
# @input
#   macro {name, label, fuel, fluid}
#       名前・状態・燃料の回数・液体の文(ほかのキーも渡ってくるが使わない)
# @within function test:machine/status

$data modify entity @s data.machine.label set value "$(name) [$(label)] 燃料 $(fuel)$(fluid)"
