#> test:job/grant_exp/all
# で実行済み)。転職の概念が無いため、#reward test.temporaryぶんのEXPを解放済みの全職業へ同時に与える
# @context 戦闘報酬を得たプレイヤー(please実行済みであること。呼び出し元test:battle/reward/to_player
# @within function test:battle/reward/to_player

data modify storage test: job_work.exp_queue set from storage test: asset.job.jobs

function test:job/grant_exp/loop

function test:job/recalc_bonus
