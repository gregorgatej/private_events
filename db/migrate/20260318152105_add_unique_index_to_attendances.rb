class AddUniqueIndexToAttendances < ActiveRecord::Migration[8.1]
  def change
    add_index :attendances, [ :attendee_id, :attended_event_id ]
  end
end
