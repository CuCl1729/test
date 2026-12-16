#> test:debug/menu/btn_in
# 欄の値を使うボタンを Dialog に足す。storage test: debug_work.ib = {label, fn, args, input, ph} を読む
# 押すと関数 fn を args に欄の値(args.<input>)を足して呼ぶ。値はトリガーの値に「欄の値×10000+番号」として乗せる
# (ph は欄の置き場所 "$(<input>)"。0以上214747以下の整数の欄だけに使える)
# @context メニューを開いたプレイヤー
# @within
#   function test:debug/menu/enemy_button
#   function test:debug/menu/material_button
#   function test:debug/menu/page/factory
#   function test:debug/menu/rng_key_build

data modify storage test: debug_work.cmds append value {args:{}}
data modify storage test: debug_work.cmds[-1].fn set from storage test: debug_work.ib.fn
data modify storage test: debug_work.cmds[-1].args merge from storage test: debug_work.ib.args
data modify storage test: debug_work.cmds[-1].input set from storage test: debug_work.ib.input
execute store result score #dbg_n test.temporary run data get storage test: debug_work.cmds
execute store result storage test: debug_work.ib.n int 1 run scoreboard players get #dbg_n test.temporary
# 番号を4桁にそろえる(欄の値のすぐ後ろに付けるので)
data modify storage test: debug_work.ib.pad set value "0"
execute if score #dbg_n test.temporary matches ..99 run data modify storage test: debug_work.ib.pad set value "00"
execute if score #dbg_n test.temporary matches ..9 run data modify storage test: debug_work.ib.pad set value "000"
function test:debug/menu/btn_in_add with storage test: debug_work.ib
data modify storage test: debug_work.dlg.actions[-1].label set from storage test: debug_work.ib.label
