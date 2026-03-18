class InvitationsController < ApplicationController
  before_action :authenticate_user!

  def create
    event = Event.find(params[:event_id])
    user = User.find(params[:user_id])

    unless event.creator == current_user
      redirect_to event_path(event), alert: "Not authorized"
      return
    end

    Attendance.create(
      attendee: user,
      attended_event: event,
      invited: true
    )

    redirect_to event_path(event), notice: "User invited."
  end
end
