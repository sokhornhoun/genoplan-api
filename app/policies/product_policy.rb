class ProductPolicy < ApplicationPolicy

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
    true
  end

  def show?
    true
  end

  def create?
    user.isRole?(:admin)
  end

  def new?
    create?
  end

  def update?
    user.isRole?(:admin)
  end

  def edit?
    update?
  end

  def destroy?
    user.isRole?(:admin)
  end

  def export?
    user.isRole?(:admin)
  end
end