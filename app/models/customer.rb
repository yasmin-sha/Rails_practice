class Customer < ApplicationRecord
    validates :email,
          format: {
            with: /\A[\w.+-]+@[a-z\d-]+\.[a-z]{2,}\z/i,
            message: "must be a valid email address"
          }

          validates :age,
          numericality: {
            only_integer: true,
            greater_than_or_equal_to: 18,
            less_than_or_equal_to: 60
          }

          validates :email, confirmation: true
validates :email_confirmation, presence: true

  has_one :profile

  has_many :orders,
           dependent: :destroy,
           before_add: :check_order,
           after_add: :order_added,
           before_remove: :check_removal,
           after_remove: :order_removed

  accepts_nested_attributes_for :orders, allow_destroy: true

  before_destroy :show_message

  def check_order(order)
    puts "Checking order: #{order.product_name}"
  end

  def order_added(order)
    puts "#{order.product_name} added successfully!"
  end

  def check_removal(order)
    puts "Removing order: #{order.product_name}"
  end

  def order_removed(order)
    puts "#{order.product_name} removed successfully!"
  end

  private

  def show_message
    puts "Customer is being destroyed!"
  end
end