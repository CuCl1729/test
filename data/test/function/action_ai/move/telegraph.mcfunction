#> test:action_ai/move/telegraph
# 技の予兆: one は前に小さな印、ring は足元に半径 range の円、cone は扇の両端と真ん中の線
# @context 敵(実行位置は敵)
# @input
#   macro {shape, range, half, mid}
# @within function test:action_ai/move/windup

$function test:action_ai/move/telegraph_$(shape) {range:$(range),half:$(half),mid:$(mid)}
