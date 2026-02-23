class Current < ActiveSupport::CurrentAttributes
  attribute :session

  def user
    session&.user
  end

  def role
    user&.role
  end
end
