class MediaFileSerializer < ActiveModel::Serializer
  attributes :id, :image_url, :thumb_url
  
  def image_url
    object.file.attached? ? Rails.application.routes.url_helpers.rails_blob_path(object.file, only_path: true) : nil
  end

  def thumb_url
    if object.file.attached? and object.file
      thumb = object.file.variant(gravity: :center, resize:"160x160^", crop:"160x160+0+0").processed
      Rails.application.routes.url_helpers.rails_representation_url(thumb, only_path: true)
    end
  end
end
