class PostsController < ApplicationController
  def index
    @posts = Post.all
  end

  def show
    @post = Post.find(params[:id])
  end

  def new
    @post = Post.new
  end

  def create
    @post = Post.new
    @post.title = params[:post][:title]
    @post.body = params[:post][:body]

    # Shorthand
    @post = Post.new(params.require(:post).permit(:title, :body))

    # Rails 8
    # @post = Post.new(params.expect(post: [ :title, :body ]))

    @post.save

    redirect_to "/posts/#{@post.id}"
  end
end
