module Callable
  extend ActiveSupport::Concern

  class_methods do
    def call(*, **)
      obj = new(*, **)
      obj.call
    end
  end
end
