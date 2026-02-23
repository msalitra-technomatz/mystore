













class Message < ApplicationRecord
  belongs_to :conversation
  belongs_to :user
  
  enum :message_type, { text: 0, image: 1, video: 2 }

  after_create_commit -> { 
    broadcast_append_to self.conversation, 
                        target: "messages_list", 
                        partial: "messages/message", 
                        locals: { message: self } 
  }
end
