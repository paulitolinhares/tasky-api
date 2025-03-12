class CardsController < ApplicationController
  include JwtAuthenticatable

  before_action :set_card, except: [ :create ]

  def create
    swimlane = @current_user.boards.find(params[:board_id]).swimlanes.find(params[:swimlane_id])

    order = swimlane.cards.size

    @card = swimlane.cards.new(card_params.merge({ order: order }))

    if @card.save
      render json: @card
    else
      render json: { error: "Error creating card", messages: @card.error_messages }, status: internal_server_error
    end
  end

  def show
    render json: @card
  end

  def update
    if @card.update(card_params)
      render json: @card
    else
      render json: { error: "Error updating card", messages: @card.error_messages }, status: internal_server_error
    end
  end

  def destroy
    if @card.update(card_params)
      render json: { message: "Card deleted successfully" }
    else
      render json: { error: "Error deleting card", messages: @card.error_messages }, status: internal_server_error
    end
  end

  private

  def set_card
    @card = @current_user.boards.find(params[:board_id]).cards.find(:id)
  end

  def card_params
    params.permit([ :title, :description, :order ])
  end
end
