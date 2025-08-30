class AddViewsCountToArticles < ActiveRecord::Migration[7.1]
   def up
    add_column :articles, :views_count, :integer, default: 0
  end

  def down
    remove_column :articles, :views_count
  end
end
