#> test:craft/custom/drop_kill
# まだ取られていない結果は、樽と一緒に落ちても材料を使っていないので消す(材料の枠の材料は、そのまま落ちる)
# @context 樽が壊れたカスタムクラフターのマーカー(test:station/gone/no_barrel から)
# @input
#   macro {show}
#       結果の枠に置いていたもの
# @within function test:station/gone/no_barrel

$kill @e[type=item,distance=..2,limit=1,nbt={Item:$(show)}]
data remove entity @s data.crafter
