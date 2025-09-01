class Product < ApplicationRecord
  belongs_to :category
  has_many :reviews, as: :reviewable
  has_one_attached :main_image

  STATUSES = %w[available backordered discontinued].freeze


  validates :name, presence: true
  validates :price, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :status, inclusion: { in: STATUSES }


  # Scopes
  STATUSES.each do |status_name|
    scope status_name, -> { where(status: status_name) }
  end
  scope :cheaper_than, ->(price) { where('price < ?', price) }
end
