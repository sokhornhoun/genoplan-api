class ProductSerializer < ActiveModel::Serializer
  attributes :id, :name, :description, :price, :created_at, :updated_at
  has_many :images

  def price
    object.price.to_i
  end
end
