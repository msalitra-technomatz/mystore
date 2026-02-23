




















class Product < ApplicationRecord
  has_many :wishlist_items, dependent: :destroy

  has_many :order_items , dependent: :destroy
  has_many :orders, through: :order_items

  has_one_attached :product_image
  belongs_to :category, optional: true
  validates :name, presence: true

end
