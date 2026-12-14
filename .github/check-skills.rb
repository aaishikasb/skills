require "json"
require "yaml"

def require_text(data, key, file)
  value = data[key] if data.is_a?(Hash)
  abort "#{file} needs a nonempty #{key}" unless value.is_a?(String) && !value.strip.empty?
end

def check_links(file, root)
  bundle = File.realpath(root) + "/"
  File.read(file).scan(/\]\(([^)]+)\)/).flatten.each do |link|
    next if link.match?(%r{\A(?:[a-z]+:|#|//)}i)

    abort "#{file} needs a relative link for #{link}" if link.start_with?("/")
    path = File.expand_path(link.sub(/[?#].*$/, ""), File.dirname(file))
    unless File.file?(path) && File.realpath(path).start_with?(bundle)
      abort "#{file} links to a missing or unbundled file: #{link}"
    end
  end
end

names = Dir.children("skills").select { |name| File.directory?("skills/#{name}") }.sort
abort "No skills found" if names.empty?
license = File.read("LICENSE")

names.each do |name|
  dir = "skills/#{name}"
  file = "#{dir}/SKILL.md"
  header = File.read(file)[/\A---\r?\n(.*?)^---\r?$/m, 1]
  abort "#{file} needs YAML frontmatter" unless header
  metadata = YAML.safe_load(header, filename: file)
  require_text(metadata, "description", file)
  abort "#{file} must declare name: #{name}" unless metadata["name"] == name
  abort "#{file} must declare the MIT license" unless metadata["license"] == "MIT"
  abort "#{dir}/LICENSE.txt must match LICENSE" unless File.read("#{dir}/LICENSE.txt") == license

  agent = "#{dir}/agents/openai.yaml"
  if File.exist?(agent)
    interface = YAML.safe_load(File.read(agent), filename: agent).fetch("interface")
    %w[display_name short_description].each { |key| require_text(interface, key, agent) }
  end
  Dir.glob("#{dir}/**/*.md").each { |doc| check_links(doc, dir) }
end

groups = JSON.parse(File.read("skills.sh.json")).fetch("groupings")
grouped = groups.flat_map { |group| group.fetch("skills") }
abort "List every skill exactly once in skills.sh.json" unless grouped.sort == names

check_links("README.md", ".")
catalog = File.read("README.md").scan(%r{\]\(skills/([^/]+)/SKILL\.md\)}).flatten
missing = names - catalog
abort "Add README.md links for #{missing.join(', ')}" unless missing.empty?

puts "Checked #{names.size} skills and their catalog entries."
