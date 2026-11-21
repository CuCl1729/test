#> test:buff/ledger/remove
# @input
#   macro {id}
# @within function test:buff/runtime/dispatch

function test:buff/ledger/begin

$execute unless data storage test: buff_ledger.ledger[{id:"$(id)"}] run return run function test:buff/ledger/end

data modify storage test: buff_ledger.work.ev set value {event:"expire",reason:"remove"}
data modify storage test: buff_ledger.work.ev.id set from storage test: buff_ledger.arg.id

$data modify storage test: buff_ledger.work.in set from storage test: buff_ledger.ledger[{id:"$(id)"}].units
function test:buff/ledger/drop_loop
$data remove storage test: buff_ledger.ledger[{id:"$(id)"}]

function test:buff/ledger/end
