module FurnitureStudio
  module Menu
    unless file_loaded?(__FILE__)
      menu = ::UI.menu("Extensions").add_submenu("Furniture Studio")

      menu.add_item("New Project") do
        FurnitureStudio::UI.show_new_project
      end

      menu.add_item("Place Cabinet Tool") do
        FurnitureStudio::UI.show_place_cabinet
      end

      menu.add_item("Create Scenes") do
        FurnitureStudio::SceneManager.create_scenes
      end

      menu.add_item("Show Cut List") do
        FurnitureStudio::CutList.show
      end

      menu.add_item("Export A3 LayOut Sheet") do
        FurnitureStudio::LayoutExporter.export_a3_sheet
      end

      file_loaded(__FILE__)
    end
  end
end