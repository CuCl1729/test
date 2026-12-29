#> test:machine/process/out_loop
# machine_work.job.out [{material, count}] を1つずつ、出すもの(machine_work.drop)に足す
# @within
#   function test:machine/process/finish
#   function test:machine/process/out_loop

execute unless data storage test: machine_work.job.out[0] run return 0
function test:machine/by/hit with storage test: machine_work.job.out[0]
data remove storage test: machine_work.job.out[0]
function test:machine/process/out_loop
