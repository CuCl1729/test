#> test:machine/load_def
# asset.machine.<id> を machine_work.def に写し、id も足す(定義が無ければ {id} だけになる)。使う液体と作る液体(machine_work.fluids)も写す
# @input
#   macro {id}
#       機械の種類
# @within function test:machine/tick_second

data modify storage test: machine_work.def set value {}
$data modify storage test: machine_work.def set from storage test: asset.machine.$(id)
$data modify storage test: machine_work.def.id set value "$(id)"
data remove storage test: machine_work.fluids
$data modify storage test: machine_work.fluids set from storage test: asset.process_fluid.$(id)
data modify storage test: machine_work.fluid_text set value ""
