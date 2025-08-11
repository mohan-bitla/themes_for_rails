module ThemesForRails
  module CommonMethods
    extend ActiveSupport::Concern

    included do
      attr_accessor :theme_name
    end

    def set_theme(name)
      return unless valid_theme_name?(name)

      theme_name = name.to_s
      # Store theme in instance variable for thread safety
      @theme_name = theme_name

      # Set theme for view rendering
      prepend_view_path(theme_view_path(theme_name)) if theme_view_path_exists?(theme_name)
    end

    def current_theme
      @theme_name || default_theme
    end

    private

    def valid_theme_name?(name)
      return false unless name.present?

      # Enhanced security: prevent path traversal and ensure safe characters
      name.to_s.match?(/\A[a-zA-Z0-9][a-zA-Z0-9_-]*[a-zA-Z0-9]\z/) || name.to_s.match?(/\A[a-zA-Z0-9]\z/)
    end

    def default_theme
      ThemesForRails.configuration.default_theme || 'default'
    end

    def theme_view_path(theme_name)
      Rails.root.join('app', 'themes', theme_name, 'views')
    end

    def theme_view_path_exists?(theme_name)
      File.directory?(theme_view_path(theme_name))
    end
  end
end
