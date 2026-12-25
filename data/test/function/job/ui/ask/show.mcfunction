#> test:job/ui/ask/show
# 文字表示のエンティティ(tag=text)の文を本文に、<yes>(test:job/ui/<do> {job})と「やめる」(スキルの画面)のボタンを付けて出す。
# nbt と score の部品は Dialog では読まれないので、文字表示のエンティティで文字にしてから使う
# @context プレイヤー
# @input
#   macro {job, yes, do}
# @within
#   function test:job/ui/abandon_ask
#   function test:job/ui/reset_ask
data modify storage test: ui_work.dlg.body set value {type:"minecraft:plain_message",contents:""}
data modify storage test: ui_work.dlg.body.contents set from entity @n[tag=text] text
$function test:ui/dialog/btn {label:"",cmd:"function test:job/ui/$(do) {job:\"$(job)\"}"}
$data modify storage test: ui_work.dlg.actions[-1].label set value {text:"$(yes)",color:"red"}
$data modify storage test: ui_work.dlg.back set value {label:"やめる",cmd:"function test:job/ui/tree {job:\"$(job)\"}"}
return run function test:ui/dialog/show
