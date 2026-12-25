#> test:battle/field_ai/contact
# プレイヤーが殴って開始する場合と同じ経路(test:battle/start)を使う
# (battle/open/setupは戦闘開始位置の8マス以内にいる敵・プレイヤーを自動的に巻き込むので、
#  ここでは戦闘のきっかけになるだけでよい)
# @context プレイヤーに接触した敵
# @within function test:battle/field_ai/chase_step

tellraw @a[distance=..32] ["",{selector:"@s"},{text:" に襲われた！",color:red}]

function test:battle/start
