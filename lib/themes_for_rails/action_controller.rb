# encoding: utf-8
module ThemesForRails

  module ActionController

    extend ActiveSupport::Concern

    included do
      include ThemesForRails::CommonMethods
      include ThemesForRails::UrlHelpers
    end

    module ClassMethods

      def theme(name, options = {})
        # Use before_action instead of deprecated before_filter
        before_action(options) do |controller|
          controller.set_theme(name)
        end
      end

    end

    def theme(name)
      # Add basic validation to prevent potential security issues
      return unless name.present? && valid_theme_name?(name)
      set_theme(name)
    end

    private

    # Add validation method to ensure theme names are safe
    def valid_theme_name?(name)
      # Allow only alphanumeric characters, hyphens, and underscores
      # This prevents path traversal and other security issues
      name.to_s.match?(/\A[a-zA-Z0-9_-]+\z/)
    end

  end

end

