#> test:station/enter_mode_next
# その定義を station_work.next に写す
# @input
#   macro {next_index}
#       次のモードの番号
# @within function test:station/enter_mode_def

$data modify storage test: station_work.next set from storage test: station_work.def.modes[$(next_index)]
