class ProductsController < ApplicationController
  before_action :set_product, only: [:edit , :update, :destroy ]
  before_action :require_login

  def index
    @products = Product.all
    @user_products = current_user.products.all
  end

  def show
     @product = Product.find(params[:id])
  end

  def new
    @product = Product.new
  end

  def create
    @product = current_user.products.build(product_params)
       if @product.save
      redirect_to products_path(@products), notice: "Product created successfully"
    else
      render :new
    end
  end

  def edit
  end

  def update

    new_images = params[:product][:images]

    if new_images
    @product.images.attach(new_images)
    end

    if @product.update(product_params.except(:images))
      redirect_to products_path(@products), notice: "Product updated successfully"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if !current_user
      redirect_to products_path, alert: "You cannot delete this product"
    else
    @product.destroy
    redirect_to products_path, notice: "Product deleted successfully"
    end

  end
  private 

  def set_product
    @product = current_user.products.find(params[:id])
    
   rescue ActiveRecord::RecordNotFound

    redirect_to products_path, alert: "You are not authorized to view this product"
  end

  def product_params 

    params.require(:product).permit(:title, :description, :price, :stock, :category, :condition, :location, images: [])

  end

 def require_login
    unless current_user
      flash[:alert] = "You must be logged in to access this section"
      redirect_to new_session_path   
    end
  end
end
