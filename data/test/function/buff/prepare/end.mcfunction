#> test:buff/prepare/end
# 内部。失敗したときの後片付け。result には既に {ok:0b,error:…} だけが入っている
# @within function test:buff/prepare
data remove storage test: buff_prepare.work
return 0
