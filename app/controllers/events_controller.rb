class EventsController < ApplicationController
  before_action :authenticate_user!, except: [ :index ]
  before_action :set_event, only: [ :show, :edit, :update, :destroy, :toggle_visibility ]
  before_action :authorize_creator!, only: [ :edit, :update, :destroy ]
  def index
    @events = Event.all
    @upcoming_events = Event.upcoming
    @past_events = Event.past
  end

  def show
    @event = Event.find(params[:id])
  end

  def new
    @event = Event.new
  end

  def create
    @event = current_user.created_events.build(event_params)

    if @event.save
      redirect_to events_path, notice: "Event created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @event.update(event_params)
      redirect_to event_path(@event), notice: "Event updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @event.destroy
    redirect_to events_path, notice: "Event deleted."
  end

  def toggle_visibility
    unless @event.creator == current_user
      redirect_to events_path, alert: "Not authorized."
      return
    end

    @event.update(private: !@event.private)

    redirect_to event_path(@event), notice: "Visibility updated."
  end

  private
    def set_event
      @event = Event.find(params[:id])
    end

    def authorize_creator!
      unless @event.creator == current_user
        redirect_to events_path, alert: "Not authorized."
      end
    end

    def event_params
      params.require(:event).permit(:title, :date, :location, :private)
    end
end
