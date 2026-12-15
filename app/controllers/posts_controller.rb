class PostsController < ApplicationController
  before_action :set_post, only: [:show, :edit, :update, :destroy, :toggle_status]
  before_action :require_login, only: [:new, :create, :edit, :update, :destroy, :toggle_status]
  before_action :require_editor, only: [:new, :create, :edit, :update, :destroy]

  def index
    @posts = Post.all.order(created_at: :desc)
    @posts = @posts.where(category: params[:category]) if params[:category].present?
    @posts = @posts.where(status: params[:status]) if params[:status].present?
    if params[:q].present?
      q = params[:q].downcase
      @posts = @posts.select { |p| p.title.downcase.include?(q) || p.body.downcase.include?(q) }
    end
  end

  def show
  end

  def new
    @post = Post.new
  end

  def create
    @post = current_user.posts.build(post_params)
    if @post.save
      redirect_to posts_path, notice: "Объявление создано"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    unless @post.user == current_user
      redirect_to posts_path, alert: "Вы можете редактировать только свои объявления"
    end
  end

  def update
    if @post.user == current_user && @post.update(post_params)
      redirect_to post_path(@post), notice: "Объявление обновлено"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @post.user == current_user
      @post.destroy
      redirect_to posts_path, notice: "Объявление удалено"
    else
      redirect_to posts_path, alert: "Вы не можете удалить чужое объявление"
    end
  end

  def toggle_status
    if @post.user == current_user
      @post.update(status: @post.status == "active" ? "closed" : "active")
      redirect_to post_path(@post), notice: "Статус объявления изменён"
    else
      redirect_to post_path(@post), alert: "Только автор может менять статус"
    end
  end

  def my_posts
    @posts = current_user.posts.order(created_at: :desc)
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def post_params
    params.require(:post).permit(:title, :body, :category, :image, :status)
  end

  def require_login
    unless logged_in?
      redirect_to login_path, alert: "Сначала войдите в систему"
    end
  end

  def require_editor
    unless can_create_posts?
      redirect_to posts_path, alert: "Создавать и редактировать объявления могут только преподаватели и лаборанты"
    end
  end
end
