class ConversationsController < ApplicationController
  before_action :set_conversation, only: %i[ show edit update destroy ]

  # GET /conversations or /conversations.json
  



  def index
    @user_list = User.joins(
      User.sanitize_sql_array([
        "INNER JOIN conversations ON 
        (users.id = conversations.sender_id AND conversations.receiver_id = ?) OR 
        (users.id = conversations.receiver_id AND conversations.sender_id = ?)",
        current_user.id, current_user.id
      ])).distinct
  end
  
  def friend_list
    @user_list = User.joins(
      User.sanitize_sql_array([
        "INNER JOIN conversations ON 
        (users.id = conversations.sender_id AND conversations.receiver_id = ?) OR 
        (users.id = conversations.receiver_id AND conversations.sender_id = ?)",
        current_user.id, current_user.id
      ])).distinct

    respond_to do |format|
      format.turbo_stream
      format.html
    end
  end

  
  def show
  end

  # GET /conversations/new
  def new
    @conversation = Conversation.new
  end

  # GET /conversations/1/edit
  def edit
  end


  def create
    @conversation = current_user.conversation_with(params[:receiver_id])
    if @conversation.save # change save to persisist?
      @message = Message.new 
      respond_to do |format|
        format.turbo_stream do
          render turbo_stream: turbo_stream.replace(
            "show_conversation",
            template: "messages/index", 
            layout: false, 
            formats: [:html], 
            locals: { conversation: @conversation, messages: @conversation.messages, message: @message }
          )
        end
        format.html { redirect_to conversations_path }
      end
    else
      render :index, status: :unprocessable_entity
    end
  end

z
  # PATCH/PUT /conversations/1 or /conversations/1.json
  def update
    respond_to do |format|
      if @conversation.update(conversation_params)
        format.html { redirect_to @conversation, notice: "Conversation was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @conversation }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @conversation.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /conversations/1 or /conversations/1.json
  def destroy
    @conversation.destroy!

    respond_to do |format|
      format.html { redirect_to conversations_path, notice: "Conversation was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_conversation
      @conversation = Conversation.last
    end

    # Only allow a list of trusted parameters through.
    def conversation_params
      params.expect(conversation: [ :sender_id, :receiver_id ])
    end
end


# @user_list = User.joins(User.sanitize_sql_array(["INNER JOIN conversations ON (users.id = conversations.sender_id AND conversations.receiver_id = ?) OR (users.id = conversations.receiver_id AND conversations.sender_id = ?)",current_user.id, current_user.id])).distinct

