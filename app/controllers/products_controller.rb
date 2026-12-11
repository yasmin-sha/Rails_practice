class ProductsController < ApplicationController
    def index
       # @product= Product.cheap
       if params[:search].present?
        @products= Product.where("name Like ?", "%#{params[:search]}%")
       else
       @products = Product.all
    end
    
    def new
    @product = Product.new
  end

end
 def create
  puts "RECEIVED PARAMS: #{params.inspect}"

  @product = Product.new(product_params)

  puts "PRODUCT ATTRIBUTES: #{@product.attributes}"

  if @product.save
    redirect_to products_path, notice: "Product created successfully."
  else
    @products = Product.all
    flash.now[:alert] = @product.errors.full_messages.join(", ")
    render :index, status: :unprocessable_entity
  end
end
  private

  def product_params
    params.require(:product).permit(:name, :price, :category)
  end
end