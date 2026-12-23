# frozen_string_literal: true

module Pages
  class ApplicationPage < Phlex::HTML
    include Components

    def initialize(site)
      @site = site
    end

    def path
      raise NotImplementedError, "#{self.class} must implement method #path"
    end

    private

    attr_reader :site
  end
end
