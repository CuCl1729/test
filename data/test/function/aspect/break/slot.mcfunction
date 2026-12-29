#> test:aspect/break/slot
# 1つのスロットのアイテムを分解する。何のアイテムかは、カスタムクラフターの1マスと同じキーで見分ける(test:craft/custom/cell)
# @context 分解台のマーカー(at 樽)
# @input
#   macro {slot, i}
#       スロットと、その何番目か
# @within function test:aspect/break/craft

$function test:craft/custom/cell {slot:$(slot),i:$(i)}
$data modify storage test: aspect_work.b set value {slot:$(slot),i:$(i)}
$data modify storage test: aspect_work.b.key set from storage test: craft_work.cells.c$(i)
function test:aspect/break/one with storage test: aspect_work.b
