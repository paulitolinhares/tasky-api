class BoardsController < ApplicationController
  include JwtAuthenticatable

  before_action :set_board, only: [ :show, :destroy ]
  def index
    render json: @current_user.boards
  end

  def create
    @board = @current_user.boards.new(board_params)

    if @board.save
      render json: @board, status: :created
    else
      render json: { error: "Error creating board", messages: @board.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def show
    render json: @board, include: {
      swimlanes: {
        include: :cards
      }
    }
  end

  def destroy
    if @board.destroy
      render json: { message: "Board deleted successfully" }
    else
      render json: { error: "Error deleting board" }, status: internal_server_error
    end
  end

  private

  def board_params
    params.permit(:title)
  end

  def set_board
    @board = @current_user.boards.includes(swimlanes: :cards).find(params[:id])
  end
end
