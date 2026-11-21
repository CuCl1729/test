#> test:job/station/click_back
# 一覧ビューへ戻る
# @context Jobステーション本体
# @within function test:job/station/main_tree

data modify entity @s data.job_ui.view set value "list"
data modify entity @s data.job_ui.page set value 0
function test:job/station/populate_list
