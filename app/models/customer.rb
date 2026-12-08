class Customer < ApplicationRecord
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