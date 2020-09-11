class MediaFileSerializer < ActiveModel::Serializer
  attributes :id, :image_url, :thumb_url
end
