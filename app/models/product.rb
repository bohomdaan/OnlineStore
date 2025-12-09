class Product < ApplicationRecord
  belongs_to :category, optional: true
  
  has_many :comments, dependent: :destroy

  validates :title, presence: true
  validates :price, numericality: { greater_than: 0 }

  # Дозволяємо пошук по полях
  def self.ransackable_attributes(auth_object = nil)
    ["id", "title", "description", "price", "stock", "category_id", "created_at", "updated_at"]
  end

  # Дозволяємо пошук по зв'язках (Тільки category і comments!)
  def self.ransackable_associations(auth_object = nil)
    ["category", "comments"]
  end
end