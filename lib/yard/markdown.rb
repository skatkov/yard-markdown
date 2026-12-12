# frozen_string_literal: true

module YARD
  module Markdown
    # Matches supported Markdown file extensions.
    FILE_PATTERN = /\.(?:md|markdown)\z/i

    # Strips leading YAML frontmatter from raw Markdown files.
    #
    # @param content [String] Raw Markdown content.
    # @return [String] Markdown without leading YAML frontmatter.
    def self.strip_yaml_frontmatter(content)
      first_line, *remaining = content.lines
      return content unless first_line&.rstrip == "---"

      closing_index = remaining.index { |line| line.rstrip == "---" }
      return content unless closing_index && yaml_frontmatter?(remaining.first(closing_index))

      remaining.drop(closing_index + 1).drop_while { |line| line.match?(/\A\s+\z/) }.join
    end

    # Reports whether lines form a valid YAML frontmatter block.
    #
    # @param lines [Array<String>] Lines between frontmatter delimiters.
    # @return [Boolean] True when lines start with a YAML key and contain only keys, continuations, or blank lines.
    def self.yaml_frontmatter?(lines)
      lines.first&.match?(/\A[^\s:]+:/) && lines.all? { |line| line.match?(/\A(?:[^\s:]+:|\s)/) }
    end
    private_class_method :yaml_frontmatter?
  end
end
