# frozen_string_literal: true

class Website
  ROOT = Bundler.root
  YAML_FILE = ROOT.join("site.yml")
  WEB_ROOT = ROOT.join("www")

  STATIC_DIR = ROOT.join("static")
  WATCHED_FILES = [YAML_FILE.to_s, ROOT.join("src/**/*.rb").to_s, ROOT.join("static/**/*").to_s].freeze

  def serve
    puts "🚀 Starting server..."
    server = WEBrick::HTTPServer.new(Port: 8000, DocumentRoot: WEB_ROOT)
    trap("INT") { server.shutdown }
    puts "🚀 Serving on http://localhost:8000"
    server.start
  end

  def generate
    @yaml = YAML.load_file(YAML_FILE, symbolize_names: true)
    verify_web_root
    copy_assets
    generate_pages
  end

  private

  def verify_web_root
    unless Dir.exist?(WEB_ROOT)
      Dir.mkdir(WEB_ROOT)
      puts "✅ Created directory #{WEB_ROOT}"
    end
  end

  def copy_assets
    FileUtils.cp_r(STATIC_DIR, WEB_ROOT)
    puts "✅ Copied #{STATIC_DIR} to #{WEB_ROOT}"
  end

  def generate_pages
    Pages.all(@yaml).each do |page|
      filepath = WEB_ROOT.join(page.path)
      File.open(filepath, "w") { |file| file.write(page.call) }
      puts "✅ Generated #{filepath}"
    end
  end
end
