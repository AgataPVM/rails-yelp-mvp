# app/controllers/restaurants_controller.rb

# Controller responsável pelas páginas/ações relacionadas a Restaurant.
# Mantemos o mínimo necessário para o MVP + versão “refactor” (form de review embutido no show).
class RestaurantsController < ApplicationController
  # GET /restaurants
  # Lista todos os restaurantes
  def index
    @restaurants = Restaurant.all
  end

  # GET /restaurants/:id
  # Mostra um restaurante específico e prepara @review para o form embutido
  def show
    @restaurant = Restaurant.find(params[:id])
    @review     = Review.new          # <- necessário para simple_form_for [@restaurant, @review]
  end

  # GET /restaurants/new
  # Exibe o form de criação de restaurante (Simple Form precisa do objeto instanciado)
  def new
    @restaurant = Restaurant.new
  end

  # POST /restaurants
  # Cria o restaurante e redireciona para o show; se inválido, renderiza :new
  def create
    @restaurant = Restaurant.new(restaurant_params)
    if @restaurant.save
      redirect_to restaurant_path(@restaurant)
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  # Strong Params: whitelista apenas os atributos permitidos
  def restaurant_params
    params.require(:restaurant).permit(:name, :address, :phone_number, :category)
  end
end
