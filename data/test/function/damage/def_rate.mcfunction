#> test:damage/def_rate
# 攻撃側の #damage test.def.pene と @s の防御から、防御の通過倍率(%)を
# #def_pass test.temporary に書く。test:damage/ と バフの属性付きダメージ(test:buff/resource/mitigate/unit)が共有する
# @context ダメージを受ける側
# @within
#   function test:buff/resource/mitigate/unit
#   function test:damage/
#   function test:enchant/hit/extra_deal

# 防御係数計算
# ①合計貫通値    = 攻撃側def.pene + 防御側def.debuff
# ②有効貫通率(%) = 合計貫通値 × 100 ÷ (100 + 防御側def.coefficient)(100で止める)
#                  coefficientが高いほど、同じ貫通値でも有効貫通率は小さくなる(=貫通耐性)
# ③残存防御      = 生DEF × (100−有効貫通率) ÷ 100(貫通されるほど防御が目減りする。
#                  目減りの度合いはcoefficientで抑えられる)
# ④通過倍率      = coefficient × 100 ÷ (残存防御 + coefficient)
#                  生DEFが大きいほど下がる(=ダメージが減る)。有効貫通率が上がるほど
#                  残存防御が縮み、通過倍率はK/(a-bx)の形で加速度的に増える
#                  (=貫通・デバフは重ねるほど1%あたりの効果が大きくなる、他のバフと逆の性質)。
#                  coefficientは貫通値が0なら②が0になるため通過倍率に影響しない=
#                  「相手の貫通・デバフにどれだけ強いか」だけを表す
# 生DEF は大きな数(test.status.def.hi / .lo)。負なら0として計算する(通過倍率は100を超えない)。③は 生DEF を100で割った商(hi×100 + lo÷100)と余り(lo を100で割った余り)に分けて掛ける。#pene_total と #effective_pene はダメージログが読む
scoreboard players operation #pene_total test.temporary = #damage test.def.pene
scoreboard players operation #pene_total test.temporary += @s test.def.debuff
scoreboard players operation #victim test.def.coefficient = @s test.def.coefficient
execute store success score #big_ok test.temporary store result score #effective_pene test.temporary run compute default integer {"type":"minecraft:min","inputs":[100,{"type":"minecraft:floor_div","left":{"type":"minecraft:mul","inputs":[{"type":"minecraft:score","target":{"type":"minecraft:fixed","name":"#pene_total"},"score":"test.temporary"},100]},"right":{"type":"minecraft:add","inputs":[{"type":"minecraft:score","target":"this","score":"test.def.coefficient"},100]}}]}
# 合計貫通値 ×100 が32bitを超えたとき(失敗すると0が入る): 正なら上限の100、負なら十分に大きな負(通過倍率はほぼ0になる)
execute if score #big_ok test.temporary matches 0 if score #pene_total test.temporary matches 1.. run scoreboard players set #effective_pene test.temporary 100
execute if score #big_ok test.temporary matches 0 if score #pene_total test.temporary matches ..0 run scoreboard players set #effective_pene test.temporary -21474836
# 生DEFが負(hi が負)か、まだ組で持っていない(hi が無い)なら0として計算する
execute unless score @s test.status.def.hi matches 0.. store success score #big_ok test.temporary store result score #def_pass test.temporary run compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:mul","inputs":[{"type":"minecraft:score","target":"this","score":"test.def.coefficient"},100]},"right":{"type":"minecraft:score","target":"this","score":"test.def.coefficient"}}
execute if score @s test.status.def.hi matches 0.. store success score #big_ok test.temporary store result score #def_pass test.temporary run compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:mul","inputs":[{"type":"minecraft:score","target":"this","score":"test.def.coefficient"},100]},"right":{"type":"minecraft:add","inputs":[{"type":"minecraft:score","target":"this","score":"test.def.coefficient"},{"type":"minecraft:mul","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:score","target":"this","score":"test.status.def.hi"},{"type":"minecraft:sub","left":100,"right":{"type":"minecraft:score","target":{"type":"minecraft:fixed","name":"#effective_pene"},"score":"test.temporary"}}]},100]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_div","left":{"type":"minecraft:score","target":"this","score":"test.status.def.lo"},"right":100},{"type":"minecraft:sub","left":100,"right":{"type":"minecraft:score","target":{"type":"minecraft:fixed","name":"#effective_pene"},"score":"test.temporary"}}]},{"type":"minecraft:floor_div","left":{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:score","target":"this","score":"test.status.def.lo"},"right":100},{"type":"minecraft:sub","left":100,"right":{"type":"minecraft:score","target":{"type":"minecraft:fixed","name":"#effective_pene"},"score":"test.temporary"}}]},"right":100}]}}
# 失敗したとき: 割る側(残存防御 + coefficient)が32bitを超えたなら、割られる側(coefficient×100)の方が小さいので答えは0。
# 割る側が0のとき(防御も係数も0)も0にする
# shortcut: coefficient が 21474836 を超えると coefficient×100 が収まらず、100 にする。そこまで大きい係数を使うようになったら割合で計算し直す
execute if score #big_ok test.temporary matches 0 run scoreboard players set #def_pass test.temporary 0
execute if score #big_ok test.temporary matches 0 if score @s test.def.coefficient matches 21474837.. run scoreboard players set #def_pass test.temporary 100
