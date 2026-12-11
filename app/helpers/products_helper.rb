module ProductsHelper
    def format_price(price)
        number_to_currency(price, unit: "Rs.")
    end

     def product_label(product)
    if product.active?
      "Available"
    else
      "Not Available"
    end
  end
  
end
