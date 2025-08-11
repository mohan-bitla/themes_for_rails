module ThemesForRails
  module ViewHelpers
    extend ActiveSupport::Concern

    def theme_stylesheet_link_tag(*sources)
      options = sources.extract_options!
      theme = options.delete(:theme) || current_theme
      
      sources.map do |source|
        themed_source = themed_stylesheet_path(source, theme)
        stylesheet_link_tag(themed_source, **options)
      end.join("\n").html_safe
    end

    def theme_javascript_include_tag(*sources)
      options = sources.extract_options!
      theme = options.delete(:theme) || current_theme
      
      sources.map do |source|
        themed_source = themed_javascript_path(source, theme)
        javascript_include_tag(themed_source, **options)
      end.join("\n").html_safe
    end

    def theme_image_tag(source, options = {})
      theme = options.delete(:theme) || current_theme
      themed_source = themed_image_path(source, theme)
      image_tag(themed_source, **options)
    end

    def theme_image_path(source, theme_name = nil)
      themed_image_path(source, theme_name)
    end

    def theme_image_url(source, theme_name = nil)
      themed_image_url(source, theme_name)
    end

    # Support for Rails 7+ importmap and asset bundling
    def theme_asset_path(asset, theme_name = nil)
      themed_asset_path(asset, theme_name)
    end
  end
end
