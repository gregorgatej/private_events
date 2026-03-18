class DeleteDuplicatesAndAddUniqueConstraintToAttendances < ActiveRecord::Migration[8.1]
  def change
    # Remove duplicates, keeping only the first attendance record for each user-event pair
    execute <<-SQL
      DELETE FROM attendances
      WHERE id NOT IN (
        SELECT MIN(id)
        FROM attendances
        GROUP BY attendee_id, attended_event_id
      )
    SQL

    remove_index :attendances, [ :attendee_id, :attended_event_id ]
    add_index :attendances, [ :attendee_id, :attended_event_id ], unique: true
  end
end
