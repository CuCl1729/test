#> test:machine/by/hit
# 出すもの(machine_work.drop)に足す
# @input
#   macro {material, count}
#       当たった副産物の素材と個数(ほかのキーも渡ってくるが使わない)
# @within
#   function test:machine/by/loop
#   function test:machine/process/out_loop

$scoreboard players set #machine_give_count test.temporary $(count)
$function test:machine/run/give_material {id:"$(material)"}
