#> test:debug/menu/casing_button_add
# @context メニューを開いたプレイヤー
# @input
#   macro {id, name}
#       筐体の種類と名前
# @within function test:debug/menu/casing_button

$function test:debug/menu/btn_tip {label:"$(name)×64",cmd:"function test:item/machine/give {id:casing_$(id),count:64}",tip:"筐体。全部同じ種類で組む"}
