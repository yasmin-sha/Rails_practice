class Product < ApplicationRecord
   # validates :name, presence: true
   before_destroy :check_product
   after_destroy :show_message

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

end
