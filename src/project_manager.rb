module FurnitureStudio
  class ProjectManager
    def self.create_project(project_name, room_width, room_depth, room_height)
      model = Sketchup.active_model
      entities = model.active_entities

      model.start_operation("Create Furniture Studio Project", true)
      entities.clear!

      project_group = entities.add_group
      project_group.name = "Furniture Studio Project"
      project_group.set_attribute("FurnitureStudio", "project_name", project_name)

      room_group = project_group.entities.add_group
      room_group.name = "Room"

      furniture_group = project_group.entities.add_group
      furniture_group.name = "Furniture"

      FurnitureStudio::Room.generate(
        room_group.entities,
        room_width,
        room_depth,
        room_height
      )

      FurnitureStudio::App.set_current_project(project_group)
      FurnitureStudio::App.set_current_furniture(furniture_group)

      FurnitureStudio::SceneManager.create_scenes

      model.commit_operation
    end
  end
end