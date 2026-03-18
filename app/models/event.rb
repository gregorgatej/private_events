class Event < ApplicationRecord
  belongs_to :creator,
             class_name: "User"

  has_many :attendances,
           foreign_key: "attended_event_id"

  has_many :attendees,
           through: :attendances,
           source: :attendee

  def self.past
    where("date < ?", Time.current)
  end

  def self.upcoming
    where("date >= ?", Time.current)
  end
end
