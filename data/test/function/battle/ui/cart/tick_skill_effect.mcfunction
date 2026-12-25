#> test:battle/ui/cart/tick_skill_effect
# 自分のスロットが取られたか確認する
# 現在の手番と、取ったボタンの印を照合して入力を受け付ける。
# スロット番号と効果idの対応はpopulate時にdata.turn.effect_slotへ控えてある
# @context 効果選択トロッコ本体(test:tickから毎tick呼ばれる)
# @within
#   function test:battle/ui/skill/inventory_changed
#   function test:tick

function test:battle/ui/cart/tick {screen:"skill_effect",action:"skill_effect/minecart_toggle",at:26,confirm:"skill_effect/minecart_resolve"}

# 詠唱ボタンはスロット26(0〜25は効果)
