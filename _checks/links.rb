# Run after "bundle exec jekyll build". This check never contacts the network.
require "nokogiri"
require "pathname"
require "uri"
require "yaml"

root = Pathname.new(ARGV.fetch(0, "_site")).expand_path
repos = Pathname.new(ARGV.fetch(1, "..")).expand_path
domain = URI(YAML.load_file("_config.yml").fetch("url"))
pages = root.glob("**/*.html").to_h { |file| [file, Nokogiri::HTML5(file.read)] }
abort "Build the site first." unless pages.key?(root / "index.html")

books = YAML.load_file("_data/notebooks.yml").values.filter_map do |entry|
  url = entry["url"]
  next unless url&.start_with?("https://github.com/")
  local = repos / File.basename(url)
  warn "Skipping notebook without a local checkout: #{local}" unless local.directory?
  [url, local] if local.directory?
end.to_h

missing = []
targets = []
pages.each do |file, doc|
  from = file.relative_path_from(root)
  base = domain + "/#{from}"
  doc.css("a[href], link[href], img[src], source[srcset]").each do |tag|
    href = tag["href"] || tag["src"] || tag["srcset"]
    dest = base + href
    if dest.host == domain.host
      path = root / URI::DEFAULT_PARSER.unescape(dest.path.delete_prefix("/"))
      path = path / "index.html" if path.directory?
      valid = path.file?
      if valid && dest.fragment && pages.key?(path)
        fragment = URI::DEFAULT_PARSER.unescape(dest.fragment)
        valid = pages[path].css("[id]").any? { |el| el["id"] == fragment }
      end
    elsif (book = books.keys.find { |url| href.start_with?(url + "/") })
      path = dest.path.sub(%r{\A#{Regexp.escape(URI(book).path)}/(?:tree|blob)/main/}, "")
      valid = (books[book] / URI::DEFAULT_PARSER.unescape(path)).exist?
      targets << href
    else
      next
    end
    missing << "#{from} -> #{href}" unless valid
  end
end
abort missing.join("\n") unless missing.empty?
puts "Checked #{pages.size} pages and #{targets.uniq.size} distinct notebook paths."
