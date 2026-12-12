# frozen_string_literal: true

require "test_helper"

class YARD::TestMarkdown < Minitest::Test
  cover "YARD::Markdown*"

  def test_strip_yaml_frontmatter_removes_valid_frontmatter_and_blank_lines
    markdown = "--- \nlayout: default\n\ntitle: JSON\nredirect_from:\n  - /old/\n--- \n \n# JSON\nBody.\n"

    assert_equal "# JSON\nBody.\n", YARD::Markdown.strip_yaml_frontmatter(markdown)
    assert_equal "# Tight\n", YARD::Markdown.strip_yaml_frontmatter("---\na: 1\n---\n# Tight\n")
    assert_equal "", YARD::Markdown.strip_yaml_frontmatter("---\na: 1\n---")
    assert_equal "    code\n", YARD::Markdown.strip_yaml_frontmatter("---\na: 1\n---\n\n    code\n")
  end

  def test_strip_yaml_frontmatter_keeps_non_frontmatter_unchanged
    [
      "",
      "# Plain\n",
      "---\n---\n# Keep\n",
      "  ---\ntitle: Indented\n---\n# Keep\n",
      "---\ntitle: Indented Close\n  ---\n# Keep\n",
      "---\n  title: Indented\n---\n# Keep\n",
      "---\n \nkey: value\n---\n# Keep\n",
      "---\nplain text\n---\n# Keep\nkey: later\n---\n",
      "---\nNote about usage: keep\n---\n# Keep\n",
      "---\ntitle: Unclosed\n# Real Heading\n---\nAfter\n",
      "---\n:leading\n---\n# Keep\n",
      "---\ntitle: Unclosed\n# Keep\n"
    ].each do |source|
      assert_equal source, YARD::Markdown.strip_yaml_frontmatter(source), source.inspect
    end
  end
end
