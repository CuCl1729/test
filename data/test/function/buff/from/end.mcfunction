#> test:buff/from/end
# 付与者の場面を終え、test:buff/from/push で退避した外側の場面に戻す
# @within
#   function test:attack/**
#   function test:battle/**
#   function test:enchant/**
#   function test:equip/**
#   function test:magic/**
#   function test:projectile/**
data remove storage test: buff_from
data modify storage test: buff_from set from storage test: buff_from_stack[0].v
data remove storage test: buff_from_stack[0]
