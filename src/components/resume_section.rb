# frozen_string_literal: true

module Components
  class ResumeSection < Phlex::HTML
    def initialize(title)
      @title = title
    end

    def view_template
      section do
        header do
          h3 { @title }
          hr
        end
        yield
      end
    end
  end
end
