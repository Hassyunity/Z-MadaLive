class Event < ApplicationRecord
  has_one_attached :image
  validates :title, :description, :event_type, :city, :date, :lat, :lng, presence: true
end
