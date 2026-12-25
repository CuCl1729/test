#> test:enchant/hit/alive
# 命中時のバフ(付与者は今の場面)と、追加ダメージ
# 呼び出し元の buff_work.pending は使い終わっていないこともあるので、戻しておく
# 場とビームのパルス(buff_from.ench_src = 付与元のキー)は、そのキーのぶんとして掛ける(test:enchant/hit/buff_src)。
# 同じキーで何度当たっても段は増えず、当たっている間は時間が保たれる(最初に当たったときに付く)
# @context 当たってまだ生きている相手
# @within function test:enchant/hit
execute if data storage test: buff_from.ench.buff[0] if data storage test: buff_from.ench_src run function test:enchant/hit/buff_src
execute if data storage test: buff_from.ench.buff[0] unless data storage test: buff_from.ench_src run data modify storage test: ench_hit.keep set from storage test: buff_work.pending
execute if data storage test: buff_from.ench.buff[0] unless data storage test: buff_from.ench_src run data modify storage test: buff_work.pending set from storage test: buff_from.ench.buff
execute if data storage test: buff_from.ench.buff[0] unless data storage test: buff_from.ench_src run function test:buff/apply_list
execute if data storage test: buff_from.ench.buff[0] unless data storage test: buff_from.ench_src run data modify storage test: buff_work.pending set from storage test: ench_hit.keep
data remove storage test: ench_hit.keep

data modify storage test: ench_hit.q set value []
execute if data storage test: buff_from.ench.extra[0] run data modify storage test: ench_hit.q set from storage test: buff_from.ench.extra
function test:enchant/hit/extra_loop
