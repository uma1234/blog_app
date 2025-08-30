class ChangeAuthorToTextInArticles < ActiveRecord::Migration[7.1]
  def change
    change_column :articles, :author, :text
  end
end
