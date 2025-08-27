# app/controllers/reviews_controller.rb
class ReviewsController < ApplicationController
  before_action :set_restaurant

  def create
    @review = Review.new(review_params)
    @review.restaurant = @restaurant

    if @review.save
      redirect_to restaurant_path(@restaurant)
    else
      # O spec “refactoring” espera voltar ao show do restaurant com o form e erros:
      render "restaurants/show", status: :unprocessable_entity
      # (Se preferir eliminar o warning de Rack recente, você pode testar :unprocessable_content,
      # mas :unprocessable_entity ainda é aceito e os specs da LW costumam usar ele.)
    end
  end

  private

  def set_restaurant
    @restaurant = Restaurant.find(params[:restaurant_id])
  end

  def review_params
    params.require(:review).permit(:content, :rating)
  end
end
