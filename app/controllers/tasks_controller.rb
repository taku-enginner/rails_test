class TasksController < ApplicationController
  def index
    render json: Task.all
  end

  def show
    render json: Task.find(params[:id].to_i)
  end

  def create
  end

  def update
  end

  def destroy
  end
end
