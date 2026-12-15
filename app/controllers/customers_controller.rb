class CustomersController < ApplicationController

    def index
    @customers = Customer.all
  end

    def new
        @customer= Customer.new
        @customer.orders.build
    end

    def create
        @customer = Customer.new(customer_params)

        if @customer.save
            redirect_to customers_path,
            notice: "Customer created successfully"
            else
                render :new, status: :unprocessable_entity
            end
        end

        private

        def customer_params
            params.require(:customer).permit(:name, :email, :email_confirmation,
    :age, orders_attributes: [:product_name])
        end
end
