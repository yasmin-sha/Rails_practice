class Product < ApplicationRecord
  has_one_attached :image
   validates :name, presence: true , if: :active?
   validates :name, uniqueness: true
   after_validation :show_validation_result
   validates :name, length: {minimum:3,   maximum: 30,
            too_short: "must have at least 3 characters",
            too_long: "must have no more than 30 characters"
          }
          validates :price, numericality: { greater_than: 0, only_integer: true }, on: :publish

          validates :category, inclusion: { in: ["Electronics", "Furniture", "Accessories"], 
           message: "is not a valid product category" }

           before_save :prepare_product

   before_destroy :check_product
   after_destroy :show_message

   after_commit :show_commit_message
   after_rollback :show_rollback_message

   before_save :check_product_price

   scope :cheap, ->{
    where("price < ?", 5000)
   }

    scope :expensive, ->{
    where("price > ?", 5000)
   }

     scope :latest, -> {
    order(created_at: :desc)
  }

  scope :top_five, -> {
    limit(5)
  }


   

   private

  
   def check_product
    puts "deleting product..."
   end

   def show_message
    puts "product deleted successfully... "
   end

   def show_validation_result
    if errors.empty?
      puts "product is valid"
    else
      puts "Product has validation errors"
    end
  end
  def prepare_product
    self.name = name.strip if name.present?
  end

  def show_commit_message
    puts "Database transection comitted successfully"
  end

  def show_rollback_message
  puts "Database transaction was rolled back!"
end

def check_product_price
 if price.present? && price <= 0
    puts "Product cannot be saved"

    throw :abort
  end
end

end
