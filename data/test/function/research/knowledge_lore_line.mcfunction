#> test:research/knowledge_lore_line
# @input
#   macro {label, have}
#       属性の表示名と今の量
# @within function test:research/knowledge_lore_loop

$data modify storage test: research_work.klore append value {text:"$(label) $(have)",color:"aqua",italic:false}
