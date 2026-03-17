class AttendancesController < ApplicationController
  before_action :authenticate_user!

  def create
    event = Event.find(params[:attended_event_id])

    current_user.attendances.create(attended_event: event)

    redirect_to event_path(event), notice: "You are now attending this event."
  end
end
