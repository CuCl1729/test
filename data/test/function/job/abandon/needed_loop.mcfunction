#> test:job/abandon/needed_loop
# job_work.abandon_q(手放す職業を前提に持つ職業)を末尾から見て、解放済みのものがあれば job_work.abandon_by にその名前を入れる
# @context プレイヤー
# @within
#   function test:job/abandon/needed_loop
#   function test:job/abandon/run
execute unless data storage test: job_work.abandon_q[-1] run return 0
function test:job/abandon/needed_entry with storage test: job_work.abandon_q[-1]
data remove storage test: job_work.abandon_q[-1]
function test:job/abandon/needed_loop
