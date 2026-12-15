#> test:item/refresh/k/plain
# id の要らない出るもの(craft/custom/out/<out>)で storage test: loot.item に作り直す
# @input
#   macro {out}
#       出るものの種類
# @within function test:item/refresh/kind

$function test:craft/custom/out/$(out)
return 1
