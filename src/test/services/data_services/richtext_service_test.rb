# frozen_string_literal: true

require "test_helper"

class DataServices::RichtextServiceTest < ActiveSupport::TestCase
  def sanitize(html)
    DataServices::RichtextService.sanitize_richtext(html)
  end

  test "script タグが除去されても p タグは残る" do
    result = sanitize("<p>a</p><script>alert(1)</script>")

    assert_includes result, "<p>a</p>"
    refute_includes result, "<script"
  end
end
