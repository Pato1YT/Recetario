json.extract! recetum, :id, :titulo, :descripcion, :tiempo_preparacion, :porciones, :categoria, :dificultad, :created_at, :updated_at
json.url recetum_url(recetum, format: :json)
