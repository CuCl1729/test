#> test:craft/custom/log_craft
# @input
#   macro {name, mat_text}
#       作ったレシピの名前と材料
# @within function test:craft/custom/consume

$function test:debug/log {msg:"クラフト: $(name) ← $(mat_text)"}
