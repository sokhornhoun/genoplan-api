# 失敗したジョブを消さない
Delayed::Worker.destroy_failed_jobs = false

# 実行ジョブがない場合に次回実行までのSleep時間（秒）
Delayed::Worker.sleep_delay = 60

# リトライ回数
Delayed::Worker.max_attempts = 0

# 最大実行時間
Delayed::Worker.max_run_time = 4.hours

# 一度に読み込むJOBの個数
Delayed::Worker.read_ahead = 10

# queueの名前
Delayed::Worker.default_queue_name = 'default'

# テスト環境ではdelayed_jobをうごかさない
Delayed::Worker.delay_jobs = !Rails.env.test?

# シグナル INT, TERM を受け取った時の挙動を制御する
Delayed::Worker.raise_signal_exceptions = :term

# ログファイル出力
Delayed::Worker.logger = Logger.new(File.join(Rails.root, 'log', 'delayed_job.log'))
