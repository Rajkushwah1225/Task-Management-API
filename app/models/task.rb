class Task < ApplicationRecord
  belongs_to :user
  enum status: {pending: 0 , completed: 1 } 
  validates :title, presence: true

  def clear_cache
     Rails.cache.delete_matched("tasks_*")
  end
end
