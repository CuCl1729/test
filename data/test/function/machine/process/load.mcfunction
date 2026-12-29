#> test:machine/process/load
# この機械の加工の一覧を machine_work.recipes に写す(無ければ空のまま)
# @input
#   macro {id}
#       機械の種類(ほかのキーも渡ってくるが使わない)
# @within function test:machine/process/start

$data modify storage test: machine_work.recipes set from storage test: asset.process.$(id)
