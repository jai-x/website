# frozen_string_literal: true

module Components
  class ResumeWork < Phlex::HTML
    def initialize(job)
      @job = job
    end

    def view_template
      render ResumeGrid.new(
        @job[:company],
        @job[:location],
        @job[:position],
        "#{@job[:start_date]} - #{@job[:end_date]}",
      )
      ul { @job[:details].each { |point| li { point } } }
    end
  end
end
