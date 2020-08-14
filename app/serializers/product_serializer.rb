class ProductSerializer < ActiveModel::Serializer
  attributes :id, :name, :description, :price, :promotionable, :point_usable, :created_at, :updated_at
  has_many :images
end
