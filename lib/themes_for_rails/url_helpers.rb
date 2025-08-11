module ThemesForRails
  module UrlHelpers
    extend ActiveSupport::Concern

    def themed_asset_path(asset, theme_name = nil)
      theme = theme_name || current_theme
      return asset_path(asset) unless theme && valid_theme_name?(theme)

      themed_path = "themes/#{theme}/#{asset}"

      # Check if themed asset exists, fallback to default
      if Rails.application.assets&.find_asset(themed_path) ||
         File.exist?(Rails.root.join('app', 'assets', themed_path))
        asset_path(themed_path)
      else
        asset_path(asset)
      end
    end

    def themed_image_path(image, theme_name = nil)
      themed_asset_path("images/#{image}", theme_name)
    end

    def themed_stylesheet_path(stylesheet, theme_name = nil)
      themed_asset_path("stylesheets/#{stylesheet}", theme_name)
    end

    def themed_javascript_path(javascript, theme_name = nil)
      themed_asset_path("javascripts/#{javascript}", theme_name)
    end

    # Rails 7+ compatible asset helpers
    def themed_image_url(image, theme_name = nil)
      asset_url(themed_image_path(image, theme_name))
    end

    def themed_stylesheet_url(stylesheet, theme_name = nil)
      asset_url(themed_stylesheet_path(stylesheet, theme_name))
    end

    def themed_javascript_url(javascript, theme_name = nil)
      asset_url(themed_javascript_path(javascript, theme_name))
    end
  end
end
