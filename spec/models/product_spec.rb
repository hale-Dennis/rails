require 'rails_helper'

RSpec.describe Product, type: :model do
  describe 'validations' do
    it 'is valid with a name and a non-negative price' do
      product = Product.new(name: 'Test Product', price: 10.99)
      expect(product).to be_valid
    end

    it 'is invalid without a name' do
      product = Product.new(price: 10.99)
      expect(product).to_not be_valid
    end

    it 'is invalid with a negative price' do
      product = Product.new(name: 'Test Product', price: -5.00)
      expect(product).to_not be_valid
    end
  end
end