module FurnitureStudio
  class Cabinet
    def self.generate(parent_entities, width, height, depth, shelf_count, door_count)
      white = Materials.get("White Melamine", [255, 255, 255])
      grey = Materials.get("Door Grey", [180, 180, 180])
      black = Materials.get("Black Adjustable Legs", [20, 20, 20])

      thickness = 18.mm
      back_thickness = 3.5.mm
      door_thickness = 18.mm
      door_gap = 3.mm

      leg_height = 100.mm
      leg_radius = 18.mm
      leg_offset = 80.mm

      shelf_front_clearance = 20.mm

      cabinet = parent_entities.add_group
      cabinet.name = "Base Cabinet"
      cabinet_entities = cabinet.entities

      carcass_z = leg_height - 25.mm

      # Side panels
      Parts.create_box(cabinet_entities, "Left Side", 0, 0, carcass_z, thickness, depth, carcass_z + height, white)
      CutList.add("Left Side", depth, height, thickness, "White Melamine")

      Parts.create_box(cabinet_entities, "Right Side", width - thickness, 0, carcass_z, width, depth, carcass_z + height, white)
      CutList.add("Right Side", depth, height, thickness, "White Melamine")

      # Bottom and top
      Parts.create_box(cabinet_entities, "Bottom", thickness, 0, carcass_z, width - thickness, depth, carcass_z + thickness, white)
      CutList.add("Bottom", width - (thickness * 2), depth, thickness, "White Melamine")

      Parts.create_box(cabinet_entities, "Top", thickness, 0, carcass_z + height - thickness, width - thickness, depth, carcass_z + height, white)
      CutList.add("Top", width - (thickness * 2), depth, thickness, "White Melamine")

      # Back panel
      Parts.create_box(cabinet_entities, "3.5mm Masonite Back", 0, depth, carcass_z, width, depth + back_thickness, carcass_z + height, white)
      CutList.add("3.5mm Masonite Back", width, height, back_thickness, "Masonite")

      # Shelves
      inside_height = height - (thickness * 2)
      shelf_gap = inside_height / (shelf_count + 1)

      shelf_count.times do |i|
        shelf_z = carcass_z + thickness + shelf_gap * (i + 1)

        Parts.create_box(
          cabinet_entities,
          "Shelf #{i + 1}",
          thickness,
          shelf_front_clearance,
          shelf_z,
          width - thickness,
          depth,
          shelf_z + thickness,
          white
        )

        CutList.add(
          "Shelf #{i + 1}",
          width - (thickness * 2),
          depth - shelf_front_clearance,
          thickness,
          "White Melamine"
        )
      end

      # Doors
      door_width = (width - (door_gap * (door_count - 1))) / door_count
      front_y = -door_thickness

      door_count.times do |i|
        x1 = i * (door_width + door_gap)
        x2 = x1 + door_width

        Parts.create_box(
          cabinet_entities,
          "Door #{i + 1}",
          x1,
          front_y,
          carcass_z,
          x2,
          0,
          carcass_z + height,
          grey
        )

        CutList.add(
          "Door #{i + 1}",
          door_width,
          height,
          door_thickness,
          "Door Grey"
        )
      end

      # Legs
      Parts.create_leg(cabinet_entities, "Front Left Leg", leg_offset, leg_offset, 0, leg_radius, leg_height, black)
      Parts.create_leg(cabinet_entities, "Front Right Leg", width - leg_offset, leg_offset, 0, leg_radius, leg_height, black)
      Parts.create_leg(cabinet_entities, "Back Left Leg", leg_offset, depth - leg_offset, 0, leg_radius, leg_height, black)
      Parts.create_leg(cabinet_entities, "Back Right Leg", width - leg_offset, depth - leg_offset, 0, leg_radius, leg_height, black)

      cabinet
    end
  end
end