#> test:buff/refresh_icons_entry
# 組み立てずにコピーするだけで済む(iconを書いていないバフは表示しない)
# 2スタック以上のときだけ、アイコンの後ろに段数を出す
# @input
#   macro {icon}
#   macro {id, stacks}
# @within function test:buff/refresh_icons_loop

$execute if data storage test: asset.buff.types[{id:"$(id)"}].icon run data modify storage test: buff_work.icons append from storage test: asset.buff.types[{id:"$(id)"}].icon
$execute if data storage test: asset.buff.types[{id:"$(id)"}].icon unless data storage test: buff_work.icon_entry{stacks:1} run data modify storage test: buff_work.icons append value {text:"$(stacks)",color:"white"}
