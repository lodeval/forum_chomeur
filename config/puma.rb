# frozen_string_literal: true
# encoding: UTF-8

if ENV["RAILS_ENV"] == "production"
  APP_ROOT = ENV["APP_ROOT"] || "/home/discourse/discourse"
  num_workers = ENV["NUM_WEBS"].to_i > 0 ? ENV["NUM_WEBS"].to_i : 2

  workers num_workers
  threads 4, 16

  bind "tcp://0.0.0.0:3000"  # Pour Render, écoute sur TCP
  stdout_redirect "#{APP_ROOT}/log/puma.log", "#{APP_ROOT}/log/puma.err.log"
  pidfile "#{APP_ROOT}/tmp/pids/puma.pid"
  state_path "#{APP_ROOT}/tmp/pids/puma.state"
  preload_app!
else
  workers 0
  threads 1, 4
  bind "tcp://127.0.0.1:3000"
  environment "development"
end
