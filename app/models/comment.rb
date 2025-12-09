class Comment < ApplicationRecord
  belongs_to :product

  def self.ransackable_attributes(auth_object = nil)
    ["id", "author", "body", "product_id", "created_at", "updated_at"]
  end
end