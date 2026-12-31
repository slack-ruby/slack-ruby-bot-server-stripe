# frozen_string_literal: true

require 'capybara/rspec'

Capybara.configure do |config|
  config.app = SlackRubyBotServer::Api::Middleware.instance
  config.server = :webrick
  config.server_port = 9293
  config.default_max_wait_time = 10 # messages fade in and out
end
