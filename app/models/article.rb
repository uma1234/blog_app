class Article < ApplicationRecord
  has_many :comments, dependent: :destroy

  before_save { puts "Saving article..." }
  validates :title, presence: true, uniqueness: true 
  validates :content, length: { minimum: 2}
  # scope :published, -> { where(published: true) }
  # scope :drafts, -> { where(published: false) }
  scope :recent, -> { order(created_at: :desc).limit(3) }
  scope :by_author, ->(author_id) { where(author_id: author_id) }
  # scope :search_by_title, ->(query) { where("LOWER(title) LIKE ?", "%#{query.downcase}%") }
  scope :search_by_title, ->(query) {
    where("LOWER(title) LIKE ?", "%#{query.to_s.downcase}%")
  }
  
end
