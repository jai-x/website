# frozen_string_literal: true

module Components
  class PageLayout < Phlex::HTML
    def initialize(title)
      @title = title
    end

    def view_template
      doctype

      html do
        head do
          meta charset: "utf-8"
          meta name: "viewport", content: "width=device-width, initial-scale=1"
          link rel: "icon", href: "/static/favicon.svg", type: "image/svg+xml"
          link rel: "stylesheet", href: "/static/style.css"
          title { @title }
        end

        body do
          yield
        end
      end
    end
  end
end
