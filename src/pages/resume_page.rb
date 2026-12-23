# frozen_string_literal: true

module Pages
  class ResumePage < ApplicationPage
    def path
      "resume.html"
    end

    def view_template
      info = site[:info]
      resume = site[:resume]

      render PageLayout.new("Resume | #{info[:name]}") do
        main(class: "resume") do
          section do
            render ResumeGrid.new(info[:name], info[:website], info[:role], info[:email])
          end

          render ResumeSection.new("Experience") do
            resume[:experience].each { |job| render ResumeWork.new(job) }
          end

          render ResumeSection.new("Education") do
            resume[:education].each do |edu|
              render ResumeGrid.new(
                edu[:institution],
                edu[:location],
                edu[:qualification],
                "#{edu[:start_date]} - #{edu[:end_date]}",
              )
            end
          end

          render ResumeSection.new("Projects") do
            resume[:projects].each do |project|
              div do
                h3 do
                  plain project[:name]
                  plain " ("
                  a(href: project[:link], target: "_blank") { project[:link].sub("https://", "") }
                  plain ")"
                end
                p { project[:summary] }
              end
            end
          end

          render ResumeSection.new("Skills") do
            resume[:skills].each do |skill|
              div do
                h3 { skill[:key] }
                p { skill[:values].join(", ") }
              end
            end
          end
        end
      end
    end
  end
end
