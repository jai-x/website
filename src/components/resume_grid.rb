# frozen_string_literal: true

module Components
  class ResumeGrid < Phlex::HTML
    def initialize(top_left, top_right, bottom_left, bottom_right)
      @top_left = top_left
      @top_right = top_right
      @bottom_left = bottom_left
      @bottom_right = bottom_right
    end

    def view_template
      div do
        div(class: "resume-row") do
          h3 { @top_left }
          span { @top_right }
        end
        div(class: "resume-row") do
          span { @bottom_left }
          span { @bottom_right }
        end
      end
    end
  end
end
