class FeedbackController < ApplicationController
  def new
  end

  def create
    # Просто виводимо на екран хеш параметрів (inspect)
    render plain: params.inspect
  end
end
