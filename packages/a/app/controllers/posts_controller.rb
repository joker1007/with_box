require_relative "../models/post"

class PostsController < Root.eval("ApplicationController")
  before_action :set_post, only: %i[ show edit update destroy ]
  before_action :set_view_path

  def set_view_path
    prepend_view_path(File.expand_path("../views", __dir__))
  end

  # GET /a/posts or /a/posts.json
  def index
    p Ruby::Box.current
    @posts = Post.filtered
  end

  # GET /a/posts/1 or /a/posts/1.json
  def show
  end

  # GET /a/posts/new
  def new
    @post = Post.new
  end

  # GET /a/posts/1/edit
  def edit
  end

  # POST /a/posts or /a/posts.json
  def create
    @post = Post.new(post_params)

    respond_to do |format|
      if @post.save
        format.html { redirect_to a_post_url(@post), notice: "Post was successfully created." }
        format.json { render :show, status: :created, location: @post }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @post.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /a/posts/1 or /a/posts/1.json
  def update
    respond_to do |format|
      if @post.update(post_params)
        format.html { redirect_to a_post_url(@post), notice: "Post was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @post }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @post.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /a/posts/1 or /a/posts/1.json
  def destroy
    @post.destroy!

    respond_to do |format|
      format.html { redirect_to a_posts_path, notice: "Post was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_post
      @post = Post.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def post_params
      params.expect(post: [ :title, :body, :published ])
    end
end
