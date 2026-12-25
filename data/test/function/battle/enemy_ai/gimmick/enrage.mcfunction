#> test:battle/enemy_ai/gimmick/enrage
# バフを付けてから通常攻撃する(「怒り」演出)
# @context 手番の敵
# @input
#   macro {buff, stacks}
#       自分に付けるバフと段数
# @within function test:battle/enemy_ai/roll/act_gimmick

tellraw @a[distance=..64] ["",{selector:"@s"},{text:" は怒りに震えている！",color:red}]

$function test:buff/apply {id:"$(buff)",stacks:$(stacks)}

function test:battle/action/attack
