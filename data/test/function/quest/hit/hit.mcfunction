#> test:quest/hit/hit
# need に届いたら次の段階へ
# @context プレイヤー(oh_my_dat は @s を指している)
# @input
#   macro {id, stage, need, add}
#       クエストの今の段階が stage なら、数を add 増やす
# @within
#   function test:quest/hit/deliver
#   function test:quest/hit/hit_p
#   function test:quest/hit/kill
#   function test:quest/hit/reach
#   function test:quest/hit/talk

$function test:quest/st_get {id:"$(id)"}
execute unless data storage test: quest_work.st{state:"active"} run return 0
$execute unless data storage test: quest_work.st{stage:$(stage)} run return 0
execute store result score #qc test.temporary run data get storage test: quest_work.st.count
$scoreboard players add #qc test.temporary $(add)
execute store result storage test: quest_work.st.count int 1 run scoreboard players get #qc test.temporary
$function test:quest/st_set {id:"$(id)"}
$execute if score #qc test.temporary matches $(need).. run return run function test:quest/advance {id:"$(id)"}
$function test:quest/notify {id:"$(id)"}
