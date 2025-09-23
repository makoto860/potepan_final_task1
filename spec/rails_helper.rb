# rails_helper.rb
# frozen_string_literal: true

# This file is copied to spec/ when you run 'rails generate rspec:install'
ENV['RAILS_ENV'] ||= 'test'
require File.expand_path('../../config/environment', __FILE__)
require 'rspec/rails'
require 'spec_helper'
require 'spree/testing_support/factories'
require 'capybara'
require 'capybara/rspec'

# Webdrivers.chrome.binary = '（/Applications/Google Chrome.app/Contents/MacOS/Google Chrome）'

# Add additional requires below this line. Rails is not loaded until this point!

# Requires supporting ruby files with custom matchers and macros, etc, in
# spec/support/ and its subdirectories. Files matching `spec/**/*_spec.rb` are
# run as spec files by default. This means that files in spec/support that end
# in _spec.rb will both be required and run as specs, causing the specs to be
# run twice. It is recommended that you do not name files matching this glob to
# end with _spec.rb. You can configure this pattern with the --pattern
# option on the command line or in ~/.rspec, .rspec or `.rspec-local`.
#
# The following line is provided for convenience purposes. It has the downside
# of increasing the boot-up time by auto-requiring all files in the support
# directory. Alternatively, in the individual `*_spec.rb` files, manually
# require only the support files necessary.
#
# Rails.root.glob('spec/support/**/*.rb').sort.each { |f| require f }

# Checks for pending migrations and applies them before tests are run.
# If you are not using ActiveRecord, you can remove these lines.
begin
  ActiveRecord::Migration.maintain_test_schema!
rescue ActiveRecord::PendingMigrationError => e
  abort e.to_s.strip
end

# require 'webdrivers'
# Webdrivers.chrome.binary = '/Applications/Google\ Chrome.app/Contents'
# '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'

RSpec.configure do |config|
  config.before(:each, type: :system) do
    driven_by :rack_test
  end

  if ENV["SELENIUM_DRIVER_URL"].present?
    chrome_binary_path =
      case RbConfig::CONFIG['host_os']
      when /darwin/
        '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'
      when /linux/
        '/usr/bin/google-chrome'
      else
        nil
      end

    Capybara.register_driver :remote_chrome do |app|
      chrome_options = Selenium::WebDriver::Chrome::Options.new
      chrome_options.binary = chrome_binary_path if chrome_binary_path

      chrome_options.add_argument('--headless')
      chrome_options.add_argument('--disable-gpu')
      chrome_options.add_argument('--no-sandbox')
      chrome_options.add_argument('--disable-dev-shm-usage')
      chrome_options.add_argument('--window-size=1400,1400')

      Capybara::Selenium::Driver.new(
        app,
        browser: :remote,
        url: ENV["SELENIUM_DRIVER_URL"],
        capabilities: chrome_options
      )
    end

    Capybara.javascript_driver = :remote_chrome
  else
    # ローカル用に webdrivers を使った headless chrome を設定（必要なら）
    require 'webdrivers' # 自動で chromedriver をダウンロード

    Capybara.javascript_driver = :selenium_chrome_headless
  end

  config.include FactoryBot::Syntax::Methods
  # Remove this line if you're not using ActiveRecord or ActiveRecord fixtures
  config.fixture_path = Rails.root.join('spec/fixtures')

  # If you're not using ActiveRecord, or you'd prefer not to run each of your
  # examples within a transaction, remove the following line or assign false
  # instead of true.
  config.use_transactional_fixtures = true

  # You can uncomment this line to turn off ActiveRecord support entirely.
  # config.use_active_record = false

  # RSpec Rails can automatically mix in different behaviours to your tests
  # based on their file location, for example enabling you to call `get` and
  # `post` in specs under `spec/controllers`.
  #
  # You can disable this behaviour by removing the line below, and instead
  # explicitly tag your specs with their type, e.g.:
  #
  #     RSpec.describe UsersController, type: :controller do
  #       # ...
  #     end
  #
  # The different available types are documented in the features, such as in
  # https://rspec.info/features/6-0/rspec-rails
  config.infer_spec_type_from_file_location!

  # Filter lines from Rails gems in backtraces.
  config.filter_rails_from_backtrace!
  # arbitrary gems may also be filtered via:
  # config.filter_gems_from_backtrace("gem name")
end
