class AdminUserOperationHistory < ApplicationRecord
  belongs_to :admin_user

  def self.operation_types = %w[login logout]

  validates :operation_type, inclusion: { in: operation_types }

  def operation_type_label
    self.class.human_attribute_name("operation_type.#{operation_type}")
  end
end
