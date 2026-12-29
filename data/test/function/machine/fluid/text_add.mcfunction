#> test:machine/fluid/text_add
# @input
#   macro {prev, name, n}
#       ここまでの文と、液体の名前と量
# @within function test:machine/fluid/text_loop

$data modify storage test: machine_work.fluid_text set value "$(prev) $(name) $(n)"
