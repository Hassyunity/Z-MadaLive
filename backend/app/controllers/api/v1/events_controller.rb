module Api
  module V1
    class EventsController < ApplicationController
      # Lecture publique
      before_action :authenticate_user!, except: [:index, :show]
      before_action :set_event, only: [:show, :update, :destroy]

      def index
        @events = Event.all
        render json: @events
      end

      def show
        render json: @event
      end

      # Actions réservées à l'admin
      def create
        @event = Event.new(event_params)
        if @event.save
          render json: @event, status: :created
        else
          render json: @event.errors, status: :unprocessable_entity
        end
      end

      def update
        if @event.update(event_params)
          render json: @event
        else
          render json: @event.errors, status: :unprocessable_entity
        end
      end

      def destroy
        @event.destroy
        head :no_content
      end

      private

      def set_event
        @event = Event.find(params[:id])
      end

      def event_params
        params.require(:event).permit(:title, :description, :event_type, :city, :date, :lat, :lng, :image)
      end
    end
  end
end
