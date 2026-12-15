require_relative "boot"
require "rails/all"

Bundler.require(*Rails.groups)

module Blog
  class Application < Rails::Application
    config.load_defaults 7.2
    config.i18n.default_locale = :ru
    config.time_zone = "Moscow"
    config.active_record.default_timezone = :local
    config.i18n.available_locales = [:ru, :en]
  end
end
