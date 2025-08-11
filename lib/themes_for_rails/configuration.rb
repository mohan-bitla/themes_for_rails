module ThemesForRails
  class Configuration
    attr_accessor :default_theme, :themes_directory, :cache_themes, :fallback_to_default

    def initialize
      @default_theme = 'default'
      @themes_directory = 'app/themes'
      @cache_themes = Rails.env.production?
      @fallback_to_default = true
    end
  end

  class << self
    attr_accessor :configuration

    def configure
      self.configuration ||= Configuration.new
      yield(configuration) if block_given?
    end

    def configuration
      @configuration ||= Configuration.new
    end
  end
end
