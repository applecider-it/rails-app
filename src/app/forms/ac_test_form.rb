class AcTestForm
  include ActiveModel::Model

  attr_accessor :message

  validates :message, presence: true
end
