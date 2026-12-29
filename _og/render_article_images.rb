# Renders each article's structured-data images (16:9, 4:3 and 1:1) and its 1200x630 social card (og) from _og/article-card.html.
# Google recommends several aspect ratios for an Article image; head.html lists these
# next to the 1200x630 social card when the files exist.
#
# Text comes from the post's front matter: card_title and card_subtitle (card_title falls back to title).
# Run from the repo root: ruby _og/render_article_images.rb [post-slug ...]
require "yaml"
require "date"
require "uri"

SIZES = { "og" => [1200, 630], "16x9" => [1200, 675], "4x3" => [1200, 900], "1x1" => [1200, 1200] }.freeze
OUT = "assets/img/og/articles"
TEMPLATE = File.expand_path("article-card.html", __dir__)
CHROME = ENV.fetch("CHROME", "google-chrome")

only = ARGV
Dir.mkdir(OUT) unless Dir.exist?(OUT)

Dir["_posts/*.md"].sort.each do |path|
  slug = File.basename(path, ".md").sub(/\A\d{4}-\d{2}-\d{2}-/, "")
  next unless only.empty? || only.include?(slug)

  front = YAML.safe_load(File.read(path)[/\A---\n(.*?)\n---/m, 1], permitted_classes: [Date])
  title = front["card_title"] || front["title"]
  sub = front["card_subtitle"].to_s

  SIZES.each do |name, (w, h)|
    query = URI.encode_www_form(title: title, sub: sub, w: w, h: h)
    file = "#{OUT}/#{slug}-#{name}.png"
    system(CHROME, "--headless=new", "--disable-gpu", "--hide-scrollbars", "--force-device-scale-factor=1",
           "--window-size=#{w},#{h}", "--virtual-time-budget=2000", "--screenshot=#{file}",
           "file://#{TEMPLATE}?#{query}", out: File::NULL, err: File::NULL) or abort("chrome failed for #{file}")
    puts file
  end
end
