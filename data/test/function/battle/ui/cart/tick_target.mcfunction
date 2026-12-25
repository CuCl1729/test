#> test:battle/ui/cart/tick_target
# 自分のスロットが取られたか確認する
# (実際に対象が割り当てられているスロットのみ判定する。空きスロットは無視)
# @context 対象選択トロッコ本体(test:tickから毎tick呼ばれる)
# @within function test:tick

function test:battle/ui/cart/tick {screen:"target",action:"target/minecart_toggle",at:8,confirm:"target/minecart_resolve"}
