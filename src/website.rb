# frozen_string_literal: true

require "fileutils"
require "yaml"

# Builds the site: wipes www/, copies public/ into it, then renders every page
# returned by Pages.all. Site-specific settings live in site.yml.
class Website
  ROOT = Pathname.new(__dir__).parent
  SITE_FILE = ROOT.join("site.yml")
  PUBLIC_DIR = ROOT.join("public")
  WEB_ROOT = ROOT.join("www")
  WATCHED_FILES = ["site.yml", "src/**/*.rb", "public/**/*", "content/**/*"]
                  .map { |glob| ROOT.join(glob).to_s }
                  .freeze

  def initialize(drafts: false)
    @drafts = drafts
    @site = YAML.load_file(SITE_FILE, symbolize_names: true)
  end

  def generate
    FileUtils.rm_rf(WEB_ROOT)
    FileUtils.cp_r(PUBLIC_DIR, WEB_ROOT)
    puts "✅ Copied public/ to www/"

    Pages.all(@site, drafts: @drafts).each { |page| write(page) }
  end

  def serve
    port = @site.fetch(:port)
    server = WEBrick::HTTPServer.new(Port: port, DocumentRoot: WEB_ROOT.to_s)
    trap("INT") { server.shutdown }
    puts "🚀 Serving on http://localhost:#{port}"
    server.start
  end

  private

  def write(page)
    path = WEB_ROOT.join(page.path)
    FileUtils.mkdir_p(path.dirname)
    File.write(path, page.call)
    puts "✅ Generated #{path.relative_path_from(ROOT)}"
  end
end
