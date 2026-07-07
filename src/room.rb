module FurnitureStudio
  class Room
    def self.generate(parent_entities, width, depth, height)
      floor_mat = Materials.get("Room Floor", [220, 220, 220])
      wall_mat = Materials.get("Room Walls", [245, 245, 245])

      wall_thickness = 100.mm

      Parts.create_box(parent_entities, "Floor", 0, 0, 0, width, depth, 20.mm, floor_mat)

      Parts.create_box(parent_entities, "Back Wall", 0, depth, 0, width, depth + wall_thickness, height, wall_mat)

      Parts.create_box(parent_entities, "Left Wall", -wall_thickness, 0, 0, 0, depth, height, wall_mat)

      Parts.create_box(parent_entities, "Right Wall", width, 0, 0, width + wall_thickness, depth, height, wall_mat)
    end
  end
end