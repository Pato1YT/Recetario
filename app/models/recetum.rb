class Recetum
  include Mongoid::Document
  include Mongoid::Timestamps
  field :titulo, type: String
  field :descripcion, type: String
  field :tiempo_preparacion, type: Integer
  field :porciones, type: Integer
  field :categoria, type: String
  field :dificultad, type: String

  validates :titulo, :descripcion, presence: true
  validates :tiempo_preparacion, :porciones, numericality: { greater_than_or_equal_to: 0 }
end
