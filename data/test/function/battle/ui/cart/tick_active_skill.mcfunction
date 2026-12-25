#> test:battle/ui/cart/tick_active_skill
# 取られたスロットを見て、
# data.turn.active_skill_slotに控えておいた対応するスキルを発動する
# (スロット番号とスキルの対応はpopulate時にdata.turn.active_skill_slotへ積んだ順のまま)
# @context アクティブスキル選択トロッコ本体(test:tickから毎tick呼ばれる)
# @within function test:tick

function test:battle/ui/cart/tick {screen:"active_skill",action:"active_skill/minecart_resolve",at:-1,confirm:""}
