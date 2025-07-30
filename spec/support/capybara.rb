require 'selenium/webdriver'

require 'capybara/rails'

Capybara.register_driver :chrome_headless do |app|
  caps = Selenium::WebDriver::Remote::Capabilities.chrome(
    'goog:chromeOptions' => {
      'args' => %w[headless no-sandbox disable-gpu disable-dev-shm-usage window-size=1400,1400]
    }
  )

  Selenium::WebDriver::Chrome.path = ENV.fetch('CHROME_BIN', '/usr/bin/google-chrome')

  Capybara::Selenium::Driver.new(app, browser: :chrome, capabilities: caps)
end

Capybara.javascript_driver = :chrome_headless
