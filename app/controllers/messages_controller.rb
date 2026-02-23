class MessagesController < ApplicationController
  before_action :set_message, only: %i[ show edit update destroy ]

 # app/controllers/messages_controller.rb

  # def index
  #   @conversation = Conversation.find(params[:conversation_id])
  #   @messages = @conversation.messages
  #   @message = Message.new 
  # end

  def create
    @conversation = Conversation.find(params[:conversation_id])
    @message = @conversation.messages.build(message_params)
    @message.user = current_user

    if @message.save
      respond_to do |format|
        format.turbo_stream do
          render turbo_stream: turbo_stream.replace(
            "message_form_container", 
            partial: "messages/form",
            layout: false, 
            locals: { message: Message.new, conversation: @conversation }
          )
        end
      end
    end
  end

  def send_to_users
    ids = params[:user_ids]
    @users = User.where(id: ids)
    @users.each do |user|
      @conversation = current_user.conversation_with(user.id)
      @message = @conversation.messages.build(user: current_user, body: "hello products")
      @message.user = current_user
      @message.save
    end
    
    respond_to do |format|

      format.turbo_stream do

        render turbo_stream: [
        turbo_stream.remove("popup_root"), 

        turbo_stream.update("flash_messages", "Messages sent!"),
        ]
      end
      format.html { head :no_content } 
    end
  end

  def show
  end

  def new
    @message = Message.new
  end

  def edit
  end



  def update
    respond_to do |format|
      if @message.update(message_params)
        format.html { redirect_to @message, notice: "Message was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @message }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @message.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @message.destroy!

    respond_to do |format|
      format.html { redirect_to messages_path, notice: "Message was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_message
      @message = Message.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def message_params
      params.expect(message: [ :conversation_id, :user_id, :body, :message_type, :stream ])
    end
end
