# lib/constraints/logged_in_constraint.rb

class LoggedInConstraint
  def matches?(request)
    request.session[:user_id].present?
  end
end
