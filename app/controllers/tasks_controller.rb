class TasksController < ApplicationController
  def index
    render json: Task.all
  end

  def show
    render json: Task.find(params[:id].to_i)
  end

  def create
    if Task.create(task_params)
      render json: {res: "create_ok"}
    else
      render json: {res: "create_ng"}
    end
  end

  def update
    if Task.find(params[:id]).update(task_params)
      render json: {res: "update_ok"}
    else
      render json: {res: "update_ng"}
    end
  end

  def destroy
    if Task.find(params[:id]).destroy
      render json: {res: "destroy_ok"}
    else
      render json: {res: "destroy_ng"}
    end
  end

  private

  def task_params
    params.require(:task).permit(:name, :limit, :status, :priority)
  end

end
