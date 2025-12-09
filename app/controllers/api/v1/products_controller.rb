module Api
  module V1
    class ProductsController < ApplicationController
      # Цей рядок НЕ ПОТРІБЕН, якщо виникає помилка ArgumentError. 
      # Видаліть його або закоментуйте:
      # skip_before_action :verify_authenticity_token

      # Залиште перевірку авторизації (якщо ви хочете захистити API)
      # або теж закоментуйте для тестів, якщо ще не налаштували токени:
    #  skip_before_action :authenticate_user!

      def index
        @products = Product.all
        render json: @products, status: :ok
      end

      def show
        @product = Product.find(params[:id])
        render json: @product, status: :ok
      end

      # ... решта методів
    end
  end
end