# frozen_string_literal: true

module Pages
  def self.all(site, **)
    [
      HomePage.new(site),
      ResumePage.new(site),
    ]
  end
end
