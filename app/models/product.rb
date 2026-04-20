class Product < ApplicationRecord
  #Relationship
  belongs_to :user
  has_many_attached :images
  
  
  #Validations
  validates :title, :description, :location, :category, :condition, :price, :stock, presence: true

 
  validates :title, length: { minimum: 5, maximum: 100 }
  validates :description, length: { minimum: 20, maximum: 2000 }
  

  validates :price, numericality: { greater_than: 0 }

 
  validates :stock, numericality: { only_integer: true, greater_than_or_equal_to: 0 }

  validates :condition, inclusion: { in: %w(New Used Refurbished),
    message: "%{value} is not a valid condition" }
    
  validates :category, inclusion: { in: ["Electronics", "Vehicles", "Property", "Fashion", "Home & Garden"],
    message: "%{value} is not a valid category" }

end
