#> test:machine/fluid/text
# 頭上の表示に足す文 machine_work.fluid_text(「 水 12 なめし液 3」。空の液体は出さない)を作る
# @context 形の揃った機械のマーカー(実行位置は核の中心)
# @within function test:machine/run

data modify storage test: machine_work.fluid_queue set from storage test: machine_work.fluids.in
data modify storage test: machine_work.fluid_queue append from storage test: machine_work.fluids.out[]
function test:machine/fluid/text_loop
