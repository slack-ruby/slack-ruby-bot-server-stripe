# frozen_string_literal: true

source 'https://rubygems.org'

case ENV['DATABASE_ADAPTER']
when 'mongoid'
  gem 'json', ENV.fetch('JSON_VERSION', '>= 0')
  gem 'kaminari-mongoid'
  gem 'mongoid', ENV['MONGOID_VERSION'] || '~> 9.1'
  gem 'mongoid-scroll'
when 'activerecord'
  gem 'activerecord', ENV['ACTIVERECORD_VERSION'] || '~> 8.1'
  gem 'json', ENV.fetch('JSON_VERSION', '>= 0')
  gem 'otr-activerecord'
  gem 'pagy_cursor'
  gem 'pg'
when nil
  warn "Missing ENV['DATABASE_ADAPTER']."
else
  warn "Invalid ENV['DATABASE_ADAPTER']: #{ENV['DATABASE_ADAPTER']}."
end

gemspec

group :development, :test do
  gem 'bundler'
  gem 'capybara'
  gem 'database_cleaner'
  gem 'fabrication'
  gem 'faker'
  gem 'faraday-follow_redirects'
  gem 'faraday-rack'
  gem 'hyperclient'
  gem 'rack-test'
  gem 'rackup'
  gem 'rake'
  gem 'rspec'
  gem 'rubocop', '~> 1.92'
  gem 'selenium-webdriver'
  gem 'stripe-ruby-mock', '~> 2.4.1', require: 'stripe_mock'
  gem 'timecop'
  gem 'vcr'
  gem 'webmock'
  gem 'webrick'
end
