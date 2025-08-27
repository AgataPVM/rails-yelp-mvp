# Restaurant representa um lugar que pode receber avaliações (reviews).
# Atributos: name, address, phone_number, category.
# Categorias válidas: chinese, italian, japanese, french, belgian.
class Restaurant < ApplicationRecord
  has_many :reviews, dependent: :destroy

  CATEGORIES = %w[chinese italian japanese french belgian].freeze

  validates :name, :address, :category, presence: true
  validates :category, inclusion: { in: CATEGORIES }
  def show
    @restaurant = Restaurant.find(params[:id])
    @review = Review.new  # ✅ necessário para o simple_form [@restaurant, @review]
  end
end
