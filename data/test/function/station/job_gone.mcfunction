#> test:station/job_gone
# Jobステーションのマーカーを、樽(中身はUIアイテムと板ガラスだけ)と飾りごと消す
# @context Jobステーションのマーカー(実行位置は樽)
# @within function test:station/tick

execute if block ~ ~ ~ barrel run data remove block ~ ~ ~ Items
execute if block ~ ~ ~ barrel run setblock ~ ~ ~ air
execute on passengers run kill @s
kill @s
