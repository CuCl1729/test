#> test:machine/load_def
# asset.machine.<id> を machine_work.def に写し、id も足す(定義が無ければ {id} だけになる)
# @input
#   macro {id}
#       機械の種類
# @within function test:machine/tick_second

data modify storage test: machine_work.def set value {}
$data modify storage test: machine_work.def set from storage test: asset.machine.$(id)
$data modify storage test: machine_work.def.id set value "$(id)"
