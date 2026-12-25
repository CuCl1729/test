#> test:battle/ui/cart/tick_skill_type
# 自分のスロットが取られたか確認する
# 現在の手番と、取ったボタンの印を照合して入力を受け付ける。
# スロット番号とタイプidの対応はpopulate時にdata.turn.type_slotへ控えてある
# @context タイプ選択トロッコ本体(test:tickから毎tick呼ばれる)
# @within
#   function test:battle/ui/skill/inventory_changed
#   function test:tick

function test:battle/ui/cart/tick {screen:"skill_type",action:"skill_type/minecart_toggle",at:26,confirm:"skill/minecart_resolve"}
