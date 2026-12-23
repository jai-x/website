# frozen_string_literal: true

module Pages
  class HomePage < ApplicationPage
    def path
      "index.html"
    end

    def view_template
      info = site[:info]

      render PageLayout.new("Home | #{info[:name]}") do
        main(class: "home") do
          h1 { info[:name] }
          a(href: "mailto:#{info[:email]}") { "Email" }
          a(href: "/resume.html") { "Resume" }
          info[:links].each do |link|
            a(href: link[:link], target: "_blank") { link[:name] }
          end
        end
      end
    end
  end
end
