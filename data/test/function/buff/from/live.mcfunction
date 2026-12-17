#> test:buff/from/live
# 付与者の場面を始めて、@s を付与者に置く(test:buff/from/push + set)。
# 相手に掛け終わったら必ず test:buff/from/end で閉じること
# @context 付与者
# @within
#   function test:action_ai/**
#   function test:attack/**
#   function test:battle/**
#   function test:equip/**
#   function test:job/**
#   function test:magic/**
function test:buff/from/push
function test:buff/from/set
