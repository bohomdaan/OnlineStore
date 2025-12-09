require 'swagger_helper'

RSpec.describe 'api/v1/products', type: :request do
  path '/api/v1/products' do
    get('Список товарів') do
      tags 'Products'
      produces 'application/json'

      response(200, 'successful') do
        run_test!
      end
    end
  end
end