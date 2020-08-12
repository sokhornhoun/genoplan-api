class MediaFile < ApplicationRecord
  validates :file, attached: false, content_type: ['image/png', 'image/jpg', 'image/jpeg'], size: {less_than: 2.megabytes}
  has_one_attached :file, dependent: :purge_later
  belongs_to :attachable_table, polymorphic: true
end
