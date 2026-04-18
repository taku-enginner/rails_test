class TasksController < ApplicationController
  def index
    render json: Task.all
  end

  def show
    render json: Task.find(params[:id].to_i)
  end

  def create

    #name = task_params[:name]
    #limit = task_params[:limit]
    #status = task_params[:status]
    #priority = task_params[:priority]

    if Task.create(task_params)
      render json: {res: "ok"}
    else
      render json: {res: "ng"}
    end
  end

  def update
  end

  def destroy
  end

  private

  def task_params
    params.require(:task).permit(:name, :limit, :status, :priority)
  end

end
