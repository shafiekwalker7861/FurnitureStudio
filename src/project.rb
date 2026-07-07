module FurnitureStudio
  class Project
    def self.generate(project_name, room_width, room_depth, room_height)
      model = Sketchup.active_model
      entities = model.active_entities

      model.start_operation("Furniture Studio Project", true)
      entities.clear!

      project = entities.add_group
      project.name = project_name

      room_group = project.entities.add_group
      room_group.name = "Room"

      furniture_group = project.entities.add_group
      furniture_group.name = "Furniture"

      model.set_attribute(
  "FurnitureStudio",
  "furniture_group_pid",
  furniture_group.persistent_id
)

      FurnitureStudio::Room.generate(
        room_group.entities,
        room_width,
        room_depth,
        room_height
      )

      model.set_attribute("FurnitureStudio", "project_name", project_name)

      FurnitureStudio::Drawing.create_scenes

      model.commit_operation
    end
  end
end