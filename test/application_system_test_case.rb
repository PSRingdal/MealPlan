require "test_helper"
require "capybara/selenium/driver"
require "capybara/selenium/driver_specializations/chrome_driver"

# Workaround for Capybara 3.40.0 + Chrome 158 ("* is not a valid URL").
# Remove once a fixed Capybara version is out.
module ClearStorageWithoutWildcard
  private

  def execute_cdp(cmd, params = {})
    if cmd == "Storage.clearDataForOrigin" && params[:origin] == "*"
      super("Network.clearBrowserCookies")                      # clear all cookies
      origin = Capybara.current_session.server&.base_url
      super(cmd, params.merge(origin: origin)) if origin        # clear storage for your app
      return
    end
    super
  end
end

Capybara::Selenium::Driver::ChromeDriver.prepend(ClearStorageWithoutWildcard)

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  driven_by :selenium, using: :headless_chrome, screen_size: [ 1400, 1400 ]
end
