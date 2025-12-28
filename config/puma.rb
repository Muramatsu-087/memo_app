# Puma configuration for Render production environment

# Thread settings
threads_count = ENV.fetch("RAILS_MAX_THREADS", 5).to_i
threads threads_count, threads_count

# Port to listen on
port ENV.fetch("PORT", 3000)

# Environment
environment ENV.fetch("RAILS_ENV", "production")

# Number of worker processes (process-level parallelism)
# 2 workers is good for Render's standard plan
workers ENV.fetch("WEB_CONCURRENCY", 2)

# Preload application for performance
preload_app!

# Allow `bin/rails restart`
plugin :tmp_restart

# Solid Queue (if enabled)
plugin :solid_queue if ENV["SOLID_QUEUE_IN_PUMA"]

# PID file (optional)
pidfile ENV["PIDFILE"] if ENV["PIDFILE"]
