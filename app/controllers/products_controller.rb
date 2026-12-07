class ProductsController < ApplicationController
    def index
        @product= Product.cheap
    end
    
end
