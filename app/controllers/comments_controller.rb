class CommentsController < ApplicationController
  def index
    render json: Comment.all
  end

  def show
    render json: Comment.find(params[:id])
  end

  def create
    # createはロールバックしてもオブジェクトを返すからtrueになってしまう
    comment = Comment.new(comment_params)
    if comment.save
      render json: {res: "create_ok"}
    else
      render json: {res: "create_ng"}
    end
  end

  def update
    if Comment.find(params[:id]).update(comment_params)
      render json: {res: "update_ok"}
    else
      render json: {res: "update_ng"}
    end
  end

  def destroy
    if Comment.find(params[:id]).destroy
      render json: {res: "destroy_ok"}
    else
      render json: {res: "destroy_ng"}
    end
  end

  private

  def comment_params
    params.require(:comment).permit(:user_id, :task_id, :text)
  end

end
