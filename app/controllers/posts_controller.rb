class PostsController < ApplicationController
  before_action :set_post, only: [:show, :edit, :update, :destroy]
  before_action :require_login, only: [:new, :create, :edit, :update, :destroy]

  def index
    @posts = Post.all.order(created_at: :desc)
  end

  def show
  end

  def new
    @post = Post.new
  end

  def create
    @post = current_user.posts.build(post_params)
    if @post.save
      redirect_to posts_path, notice: "Пост создан"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    unless @post.user == current_user
      redirect_to posts_path, alert: "Вы можете редактировать только свои посты"
    end
  end

  def update
    if @post.user == current_user && @post.update(post_params)
      redirect_to post_path(@post), notice: "Пост обновлён"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @post.user == current_user
      @post.destroy
      redirect_to posts_path, notice: "Пост удалён"
    else
      redirect_to posts_path, alert: "Вы не можете удалить чужой пост"
    end
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def post_params
    params.require(:post).permit(:title, :body)
  end

  def require_login
    unless logged_in?
      redirect_to login_path, alert: "Сначала войдите в систему"
    end
  end
end
