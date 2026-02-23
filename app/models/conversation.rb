


















class Conversation < ApplicationRecord
  belongs_to :sender, class_name: 'User', optional: true
  belongs_to :receiver, class_name: 'User'
  has_many :messages, dependent: :destroy
end

