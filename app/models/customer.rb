class Customer < ApplicationRecord
    #has_one :profile
    has_many :orders
end
