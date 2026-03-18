class AttendancesController < ApplicationController
  before_action :authenticate_user!

  def create
    event = Event.find(params[:attended_event_id])

    if event.private?
      invited = Attendance.exists?(
        attendee: current_user,
        attended_event: event,
        invited: true
      )

      unless invited
        redirect_to event_path(event), alert: "You are not invited."
        return
      end
    end

    # Check if already attending
    if current_user.attendances.exists?(attended_event: event)
      redirect_to event_path(event), alert: "You are already attending this event."
      return
    end

    current_user.attendances.create(attended_event: event)
    redirect_to event_path(event), notice: "You are now attending this event."
  end

  def destroy
    attendance = Attendance.find(params[:id])

    if attendance.attendee == current_user
      attendance.destroy
      redirect_to user_path(current_user), notice: "You are no longer attending this event."
    else
      redirect_to events_path, alert: "Not authorized."
    end
  end
end
