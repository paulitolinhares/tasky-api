class SwimlanesController < ApplicationController
  include JwtAuthenticatable

  before_action :set_swimlane, except: [ :create ]

  def create
    board = @current_user.boards.find(params[:board_id])
    order = board.swimlanes.size
    @swimlane = board.swimlanes.new(swimlane_params.merge({ order: order }))

    if @swimlane.save
      render json: @swimlane
    else
      render json: { error: "Error creating swimlane", messages: @swimlane.error_messages }, status: internal_server_error
    end
  end

  def update
    if @swimlane.update(swimlane_params)
      render json: @swimlane
    else
      render json: { error: "Error updating swimlane", messages: @swimlane.error_messages }, status: internal_server_error
    end
  end

  def destroy
    if @swimlane.destroy
      render json: { message: "Swimlane deleted successfully" }
    else
      render json: { error: "Error deleting swimlane", messages: @swimlane.error_messages }, status: internal_server_error
    end
  end

  private

  def set_swimlane
    @swimlane = @current_user.boards.find(params[:board_id]).swimlanes.find(params[:id])
  end

  def swimlane_params
    params.permit([ :title, :order ])
  end
end
