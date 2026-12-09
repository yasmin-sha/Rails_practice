class User < ApplicationRecord
  validates :terms_of_service, acceptance: true
    validate :check_product_name
    after_create :show_message

    def check_product_name
      if name == "Fake"
        errors.add(:name, "cannot be fake")
      end
    end

    private
    def show_message
      puts "User created successfully"
    end
    
end