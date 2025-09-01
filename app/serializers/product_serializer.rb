class ProductSerializer < ActiveModel::Serializer
  include Rails.application.routes.url_helpers
  attributes :id, :name, :description, :price

  belongs_to :category
  has_many :reviews

  def main_image_url
    url_for(object.main_image) if object.main_image.attached?
  end
end
