class ChangeTitleTypeInPosts < ActiveRecord::Migration[7.1]
  def change
    change_column :posts, :tile, :text
  end
end
 