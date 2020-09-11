class MediaFile < ApplicationRecord
  validates :file, attached: false, content_type: ['image/png', 'image/jpg', 'image/jpeg'], size: {less_than: 2.megabytes}
  has_one_attached :file, dependent: :purge_later
  belongs_to :attachable_table, polymorphic: true

  def image_url
    file.attached? ? Rails.application.routes.url_helpers.rails_blob_path(file, only_path: true) : nil
  end

  def thumb_url
    if file.attached? and file.present?
      thumb = file.variant(gravity: :center, resize:"160x160^", crop:"160x160+0+0").processed
      Rails.application.routes.url_helpers.rails_representation_url(thumb, only_path: true)
    end
  end
end
