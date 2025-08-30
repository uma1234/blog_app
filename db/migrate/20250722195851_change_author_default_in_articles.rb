class ChangeAuthorDefaultInArticles < ActiveRecord::Migration[7.1]
  def change
    change_column_default :articles, :author, from: nil, to: "Guest"
    change_column_null :articles, :author, false
  end
end
