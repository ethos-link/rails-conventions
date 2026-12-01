#!/usr/bin/env ruby
# frozen_string_literal: true

require "pathname"
require "yaml"

root = Pathname.new(__dir__).join("..").expand_path
skill = root.join("SKILL.md")
errors = []
links = {}

frontmatter = skill.read[/\A---\n(.*?)\n---\n/m, 1]

begin
  metadata = YAML.safe_load(frontmatter || "")
  unless metadata.is_a?(Hash) && metadata["name"] == root.basename.to_s
    errors << "SKILL.md name must match the directory name"
  end
  unless metadata.is_a?(Hash) && metadata["description"].is_a?(String) && !metadata["description"].strip.empty?
    errors << "SKILL.md requires a description"
  end
rescue Psych::Exception => error
  errors << "SKILL.md frontmatter is invalid: #{error.message}"
end

errors << "Missing agents/openai.yaml" unless root.join("agents/openai.yaml").file?

markdown = root.glob("**/*.md").reject(&:symlink?)
markdown.each do |path|
  relative = path.relative_path_from(root)
  content = path.read
  errors << "#{relative}: missing final newline" unless content.end_with?("\n")

  content.each_line.with_index(1) do |line, number|
    errors << "#{relative}:#{number}: trailing whitespace" if line.match?(/[ \t]+\n\z/)
  end

  links[path] = content.scan(/\]\(([^\s)#]+)(?:#[^\s)]+)?\)/).flatten.filter_map do |target|
    next if target.match?(%r{\A(?:[a-z][a-z0-9+.-]*:|//)}i)

    destination = path.dirname.join(target).cleanpath
    errors << "#{relative}: missing link target #{target}" unless destination.exist?
    destination
  end
end

reachable = {}
pending = [skill]
until pending.empty?
  path = pending.pop
  next if reachable[path]

  reachable[path] = true
  pending.concat(links.fetch(path, []))
end

markdown.select { |path| path.dirname == root.join("references") }.each do |path|
  errors << "#{path.relative_path_from(root)}: unreachable from SKILL.md" unless reachable[path]
end

if errors.any?
  warn errors.join("\n")
  exit 1
end

puts "rails-conventions skill validation passed"
