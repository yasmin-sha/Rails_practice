class ProductsController < ApplicationController
    def index
       # @product= Product.cheap
       @products = Product.all
    end
    
end
