class CommentsController < ApplicationController
  before_action :require_login

  def create
    post = Post.find(params[:post_id])
    comment = post.comments.build(comment_params.merge(user: current_user))
    if comment.save
      if post.user != current_user && comment.parent_id.nil?
        Notification.create(
          user: post.user,
          message: "Новый вопрос к объявлению «#{post.title}» от #{current_user.first_name} #{current_user.last_name}",
          link: post_path(post),
          read: false
        )
      end
      redirect_to post_path(post), notice: "Комментарий добавлен"
    else
      redirect_to post_path(post), alert: "Комментарий слишком короткий"
    end
  end

  def destroy
    post = Post.find(params[:post_id])
    comment = post.comments.find(params[:id])
    if comment.user == current_user
      comment.destroy
      redirect_to post_path(post), notice: "Комментарий удалён"
    else
      redirect_to post_path(post), alert: "Нельзя удалить чужой комментарий"
    end
  end

  private

  def comment_params
    params.require(:comment).permit(:body, :parent_id)
  end

  def require_login
    unless logged_in?
      redirect_to login_path, alert: "Сначала войдите в систему"
    end
  end
end
