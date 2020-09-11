class UserPolicy < ApplicationPolicy

  class Scope < Scope
    def resolve
      if user.isRole?(:admin)
        scope.all
      else
        scope.all
      end
    end
  end

  def index?
    user.isRole?(:admin)
  end

  def export?
    user.isRole?(:admin)
  end
end
