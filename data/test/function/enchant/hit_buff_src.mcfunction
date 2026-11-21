#> test:enchant/hit_buff_src
# 場・ビームのパルスの命中時のバフを、付与元のキー(buff_from.ench_src)のぶんとして掛ける
# @context 相手
# @within function test:enchant/hit_alive
data modify storage test: ench_hit.bq set from storage test: buff_from.ench.buff
function test:enchant/hit_buff_src_loop
