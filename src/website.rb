# frozen_string_literal: true

require "fileutils"
require "yaml"

# Builds the site: wipes www/, copies public/ into it, then renders every page
# returned by Pages.all. Site-specific settings live in site.yml.
#
# Dev builds (./run) also include drafts and live reload: each page polls
# /__build, a file rewritten at the end of every build, and reloads when it
# changes. Production builds (./run generate) contain neither.
class Website
  ROOT = Pathname.new(__dir__).parent
  SITE_FILE = ROOT.join("site.yml")
  PUBLIC_DIR = ROOT.join("public")
  WEB_ROOT = ROOT.join("www")
  WATCHED_FILES = ["site.yml", "src/**/*.rb", "public/**/*", "content/**/*"]
                  .map { |glob| ROOT.join(glob).to_s }
                  .freeze
  BUILD_ID_FILE = WEB_ROOT.join("__build")
  LIVE_RELOAD_SCRIPT = <<~HTML
    <script>
      (() => {
        let build;
        console.log("🔄 Live reload: polling /__build for changes");
        setInterval(async () => {
          try {
            const res = await fetch("/__build", { cache: "no-store" });
            if (!res.ok) return;
            const id = await res.text();
            if (build && id !== build) {
              console.log("✨ Live reload: new build detected, reloading");
              location.reload();
            }
            build = id;
          } catch {}
        }, 500);
      })();
    </script>
  HTML

  def initialize(dev: false)
    @dev = dev
    @site = YAML.load_file(SITE_FILE, symbolize_names: true)
  end

  def generate
    FileUtils.rm_rf(WEB_ROOT)
    FileUtils.cp_r(PUBLIC_DIR, WEB_ROOT)
    puts "✅ Copied public/ to www/"

    Pages.all(@site, drafts: @dev).each { |page| write(page) }
    File.write(BUILD_ID_FILE, Time.now.to_f.to_s) if @dev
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
    html = page.call
    html = html.sub("</body>", "#{LIVE_RELOAD_SCRIPT}</body>") if @dev
    File.write(path, html)
    puts "✅ Generated #{path.relative_path_from(ROOT)}"
  end
end
