#> test:buff/ledger/refresh_loop
# @input
#   macro {buff_ledger, arg, work, in, work, out}
#   macro {duration}
# @within
#   function test:buff/ledger/refresh
#   function test:buff/ledger/refresh_loop

execute unless data storage test: buff_ledger.work.in[0] run return 0

data modify storage test: buff_ledger.work.out append from storage test: buff_ledger.work.in[0]
data remove storage test: buff_ledger.work.in[0]
$data modify storage test: buff_ledger.work.out[-1].remaining set value $(duration)

function test:buff/ledger/refresh_loop with storage test: buff_ledger.arg
