# This configuration file will be evaluated by Puma. The top-level methods that
# are invoked here are part of Puma's configuration DSL. For more information
# about methods provided by the DSL, see https://puma.io/puma/Puma/DSL.html.
#
# Puma starts a configurable number of processes (workers) and each process
# serves each request in a thread from an internal thread pool.
#
# You can control the number of workers using ENV["WEB_CONCURRENCY"]. You
# should only set this value when you want to run 2 or more workers. The
# default is already 1.
#
# The ideal number of threads per worker depends both on how much time the
# application spends waiting for IO operations and on how much you wish to
# prioritize throughput over latency.
#
# As a rule of thumb, increasing the number of threads will increase how much
# traffic a given process can handle (throughput), but due to CRuby's
# Global VM Lock (GVL) it has diminishing returns and will degrade the
# response time (latency) of the application.
#
# The default is set to 3 threads as it's deemed a decent compromise between
# throughput and latency for the average Rails application.
#
# Any libraries that use a connection pool or another resource pool should
# be configured to provide at least as many connections as the number of
# threads. This includes Active Record's `pool` parameter in `database.yml`.
threads_count = ENV.fetch("RAILS_MAX_THREADS", 3)
threads threads_count, threads_count

# Specifies the `port` that Puma will listen on to receive requests; default is 3000.
port ENV.fetch("PORT", 3000)

# Allow puma to be restarted by `bin/rails restart` command.
plugin :tmp_restart

# Run the Solid Queue supervisor inside of Puma for single-server deployments
plugin :solid_queue if ENV["SOLID_QUEUE_IN_PUMA"]

# Specify the PID file. Defaults to tmp/pids/server.pid in development.
# In other environments, only set the PID file if requested.
pidfile ENV["PIDFILE"] if ENV["PIDFILE"]

######################################################################
# puma_worker_killerの設定 BEGIN

workers ENV.fetch("WEB_CONCURRENCY", 2).to_i

# ワーカーを fork する前に、マスタープロセスでアプリを読み込んでおく
preload_app!

before_fork do
  require "puma_worker_killer"

  PumaWorkerKiller.config do |config|
    config.ram           = ENV.fetch("PUMA_RAM_MB", 1024).to_i  # Puma全体の上限(MB)
    # config.ram           = ENV.fetch("PUMA_RAM_MB", 512).to_i  # 動作確認用

    config.percent_usage = 0.90 # ramの90%を超えたらワーカーを停止

    config.frequency     = 30  # 監視間隔 (秒)
    # config.frequency     = 10  # 動作確認用

    config.rolling_restart_frequency = false  # 定期再起動 (秒)。無効にするなら false
  end

  PumaWorkerKiller.start
end

# puma_worker_killerの設定 END
######################################################################

# テストではCapybaraがシングルモードで起動するので、警告を出さない
silence_fork_callback_warning if ENV["RAILS_ENV"] == "test"
