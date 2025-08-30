class CommentsController < ApplicationController
  def create
    article = Article.find(params[:article_id])
    comment = article.comments.build(comment_params)
    comment.user_id = session[:user_id] # Ensure user is logged in (via constraint)

    if comment.save
      redirect_to article_path(article), notice: 'Comment posted!'
    else
      redirect_to article_path(article), alert: 'Comment could not be posted.'
    end
  end

  private

  def comment_params
    params.require(:comment).permit(:content)
  end
end
