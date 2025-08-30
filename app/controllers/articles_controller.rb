class ArticlesController < ApplicationController
  before_action :set_article, only: %i[ show edit update destroy ]
  around_action :track_time
  after_action :log_response

  # GET /articles or /articles.json
  def index
    # @articles = Article.all
     if params[:query].present?
      @articles = Article.search_by_title(params[:query])
    else
      @articles = Article.all
    end
  end

  # GET /articles/1 or /articles/1.json
   def show
    @article = Article.find(params[:id])
    @comments = @article.comments.includes(:user)
  end

  # GET /articles/new
  def new
    @article = Article.new
  end

  # GET /articles/1/edit
  def edit
  end

  # POST /articles or /articles.json
  def create
    @article = Article.new(article_params)

    respond_to do |format|
      if @article.save
        format.html { redirect_to @article, notice: "Article was successfully created." }
        format.json { render :show, status: :created, location: @article }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @article.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /articles/1 or /articles/1.json
  def update
    respond_to do |format|
      if @article.update(article_params)
        format.html { redirect_to @article, notice: "Article was successfully updated." }
        format.json { render :show, status: :ok, location: @article }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @article.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /articles/1 or /articles/1.json
  def destroy
    @article.destroy!

    respond_to do |format|
      format.html { redirect_to articles_path, status: :see_other, notice: "Article was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  # PATCH /articles/:id/publish
  def publish
    @article = Article.find(params[:id])
    @article.update(published: true)
    redirect_to @article, notice: "Article published successfully."
  end

  # PATCH /articles/:id/unpublish
  def unpublish
    @article = Article.find(params[:id])
    @article.update(published: false)
    redirect_to @article, notice: "Article unpublished successfully."
  end


  private
    # Use callbacks to share common setup or constraints between actions.
    def set_article
      @article = Article.find(params[:id])
    end
    def track_time
      start = Time.now
      yield  # Executes the action
      Rails.logger.info "Action took #{Time.now - start}s"
    end

    def log_response
      Rails.logger.info "Status: #{response.status}"
    end

    # Only allow a list of trusted parameters through.
    def article_params
      params.require(:article).permit(:title, :content, :author)
    end
end
