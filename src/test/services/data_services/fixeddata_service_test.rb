# frozen_string_literal: true

require "test_helper"

class DataServices::FixeddataServiceTest < ActiveSupport::TestCase
  test "prefectures は Hash を返す" do
    assert_kind_of Hash, DataServices::FixeddataService.prefectures
  end

  test "prefectures は ID をキーに都道府県名を返す" do
    prefectures = DataServices::FixeddataService.prefectures

    assert_equal "北海道", prefectures[1]
    assert_equal "青森県", prefectures[2]
    assert_equal "山形県", prefectures[6]
  end
end
