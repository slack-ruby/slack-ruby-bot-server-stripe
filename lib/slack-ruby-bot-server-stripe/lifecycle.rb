# frozen_string_literal: true

SlackRubyBotServer::Config.service_class.instance.on :starting do |team|
  team.check_stripe!
rescue StandardError => e
  SlackRubyBotServer::Service.logger.error e
end

SlackRubyBotServer::Config.service_class.instance.every :day do
  Team.each do |team|
    team.check_stripe!
  rescue StandardError => e
    SlackRubyBotServer::Service.logger.error e
  end
end
