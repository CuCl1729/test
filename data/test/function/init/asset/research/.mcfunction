#> test:init/asset/research/
# 研究のレジストリ(スプレッドシートの「観測」「研究」タブから生成)。asset.scan.<id>・asset.scan_ids・asset.scan_{entity,block,item}、
# asset.research.<id>・asset.research_ids
# @within function test:init/asset/

data modify storage test: asset.scan set value {}
data modify storage test: asset.scan_ids set value []
data modify storage test: asset.research set value {}
data modify storage test: asset.research_ids set value []
# 相(asset.aspects・asset.aspect_mix・asset.aspect_item)。使うのは test:aspect/
function test:init/asset/research/generated/aspects
function test:init/asset/research/generated/research
