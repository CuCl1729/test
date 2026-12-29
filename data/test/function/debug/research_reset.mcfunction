#> test:debug/research_reset
# 自分の研究・調べ済み(test.research)、相(次の tick に初めの数から)、研究で解放したもの(test.unlock)を消す(試し直し用)。
# 魔法要素の習得(test.magic.known)は消さない。移行済みの印(test.research.migrated)も消えるので、
# 研究のGUIを開くと移行がもう一度動き、習得済みの魔法要素だけを解放する研究はまた済になる
# @context プレイヤー
# @within function test:debug/menu/page/research

function #oh_my_dat:please
data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.research
data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.unlock
data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.aspect
scoreboard players reset @s test.aspect.ready
tellraw @s {text:"研究・相・調べ済みを消した",color:"gray"}
