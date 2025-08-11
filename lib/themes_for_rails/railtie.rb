# encoding: utf-8
module ThemesForRails
  class Railtie < ::Rails::Railtie

    config.themes_for_rails = ActiveSupport::OrderedOptions.new

    config.to_prepare do
      ThemesForRails::Railtie.config.themes_for_rails.each do |key, value|
        ThemesForRails.config.send "#{key}=".to_sym, value
      end
      
      # Adding theme stylesheets path to sass, automatically. 
      ThemesForRails.add_themes_path_to_sass if ThemesForRails.config.use_sass?
    end

    initializer "themes_for_rails.action_controller" do
      ActiveSupport.on_load(:action_controller_base) do
        include ThemesForRails::ActionController
      end
    end

    initializer "themes_for_rails.action_view" do
      ActiveSupport.on_load(:action_view) do
        include ThemesForRails::ViewHelpers
        include ThemesForRails::UrlHelpers
      end
    end

    # Add theme paths to asset pipeline
    initializer "themes_for_rails.assets" do |app|
      if app.config.respond_to?(:assets)
        themes_path = Rails.root.join('app', 'themes')
        if Dir.exist?(themes_path)
          Dir.glob(themes_path.join('*', 'assets', '*')).each do |path|
            app.config.assets.paths << path if Dir.exist?(path)
          end
        end
      end
    end

    rake_tasks do
      load "tasks/themes_for_rails.rake"
    end
  end
end