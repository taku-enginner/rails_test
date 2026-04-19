class TasksController < ApplicationController
  def index
    render json: Task.all
  end

  def show
    render json: Task.find(params[:id])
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

・createは作成できなくてもオブジェクトを返して絶対trueになるのでテストで引っかかる
・そもそもテスト駆動的に書く
・作成時、更新時はリターンでjsonオブジェクトを返す
・ステータスコードを返す
・idが無い場合に500エラーになるので、404を返すようにする
・findの記述が重複してるので、before_actionを書く
・destroyの戻り値だけに頼るより、destroy!かdestroyed?を使う方が意図が明確
・エラーレスポンスの中身がわからないので、バリデーション結果を返すようにする
・レスポンス形式を統一する
・今はファットコントローラー状態なので、複雑化したらservice切り出しを検討
・パラメータ不正時は400か422を意識する
・indexの返し方を並び順や件数制限を考える
・show update destroyの対象取得後の共通化　インスタンス変数を使う

