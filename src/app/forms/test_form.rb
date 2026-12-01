class TestForm
  include ActiveModel::Model

  attr_accessor :list_val, :radio_val, :datetime_val

  validates :list_val, presence: true
  validates :radio_val, presence: true
  validates :datetime_val, presence: true
end
