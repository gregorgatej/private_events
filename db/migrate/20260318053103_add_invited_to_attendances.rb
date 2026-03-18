class AddInvitedToAttendances < ActiveRecord::Migration[8.1]
  def change
    add_column :attendances, :invited, :boolean, default: false
  end
end
