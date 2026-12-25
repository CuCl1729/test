#> test:machine/run/eject
# そのスロットのものを丸ごと、出すもの(machine_work.drop)に移す。搬出口に入れるのは test:machine/port/out/place_all
# @context 機械のマーカー(実行位置は入れ物)
# @input
#   macro {lot}
#       入れ物の中のスロット(ほかのキーも渡ってくるが使わない)
# @within function test:machine/port/sort_item_loop

$data modify storage test: machine_work.drop append from block ~ ~ ~ Items[{Slot:$(Slot)b}]
data remove storage test: machine_work.drop[-1].Slot
$data remove block ~ ~ ~ Items[{Slot:$(Slot)b}]
