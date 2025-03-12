class Board < ApplicationRecord
  belongs_to :user
  has_many :swimlanes, dependent: :destroy
  has_many :cards, through: :swimlanes, dependent: :destroy

  validates :title, presence: true
end
