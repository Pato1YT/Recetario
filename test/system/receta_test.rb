require "application_system_test_case"

class RecetaTest < ApplicationSystemTestCase
  setup do
    @recetum = receta(:one)
  end

  test "visiting the index" do
    visit receta_url
    assert_selector "h1", text: "Receta"
  end

  test "should create recetum" do
    visit receta_url
    click_on "New recetum"

    fill_in "Categoria", with: @recetum.categoria
    fill_in "Descripcion", with: @recetum.descripcion
    fill_in "Dificultad", with: @recetum.dificultad
    fill_in "Porciones", with: @recetum.porciones
    fill_in "Tiempo preparacion", with: @recetum.tiempo_preparacion
    fill_in "Titulo", with: @recetum.titulo
    click_on "Create Recetum"

    assert_text "Recetum was successfully created"
    click_on "Back"
  end

  test "should update Recetum" do
    visit recetum_url(@recetum)
    click_on "Edit this recetum", match: :first

    fill_in "Categoria", with: @recetum.categoria
    fill_in "Descripcion", with: @recetum.descripcion
    fill_in "Dificultad", with: @recetum.dificultad
    fill_in "Porciones", with: @recetum.porciones
    fill_in "Tiempo preparacion", with: @recetum.tiempo_preparacion
    fill_in "Titulo", with: @recetum.titulo
    click_on "Update Recetum"

    assert_text "Recetum was successfully updated"
    click_on "Back"
  end

  test "should destroy Recetum" do
    visit recetum_url(@recetum)
    click_on "Destroy this recetum", match: :first

    assert_text "Recetum was successfully destroyed"
  end
end
