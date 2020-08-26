class OrderPolicy < ApplicationPolicy

  class Scope < Scope
    def resolve
      if user.isRole?(:admin)
        scope.all
      else
        scope.all
      end
    end
  end

  def export?
    user.isRole?(:admin)
  end
end
