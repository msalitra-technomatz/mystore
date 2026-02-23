








class User < ApplicationRecord
  has_secure_password
  
  # Auth & Account
  has_many :sessions, dependent: :destroy
  normalizes :email_address, with: ->(e) { e.strip.downcase }

  # E-commerce
  has_one :wishlist, dependent: :destroy
  has_many :wishlist_items, through: :wishlist 
  
  has_many :orders, dependent: :destroy
  has_many :order_items, through: :orders\

  # Social / Groups
  has_many :group_members
  has_many :groups, through: :group_members
  
  # Contacts & Friends

  has_many :contacts, foreign_key: :user_id
  has_many :contact_user, class_name: "Contact", foreign_key: :contact_user_id

  has_many :friends, through: :contacts, source: :contact_user
  has_many :followers, through: :contact_receipts, source: :user


  has_many :initiated_conversations, class_name: 'Conversation', foreign_key: 'sender_id', dependent: :destroy
  has_many :received_conversations, class_name: 'Conversation', foreign_key: 'receiver_id', dependent: :destroy
  has_many :messages, dependent: :destroy

  

  def conversation_with(receiver_id)

    Conversation.where(sender_id: self.id, receiver_id: receiver_id)
                .or(Conversation.where(sender_id: receiver_id, receiver_id: self.id))
                .first_or_create!(sender_id: self.id, receiver_id: receiver_id)
  end



end
