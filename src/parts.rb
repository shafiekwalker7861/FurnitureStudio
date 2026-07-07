module FurnitureStudio
  module Parts
    def self.create_box(parent_entities, name, x1, y1, z1, x2, y2, z2, material = nil)
      group = parent_entities.add_group
      group.name = name
      e = group.entities

      p = [
        [x1, y1, z1],
        [x2, y1, z1],
        [x2, y2, z1],
        [x1, y2, z1],
        [x1, y1, z2],
        [x2, y1, z2],
        [x2, y2, z2],
        [x1, y2, z2]
      ]

      faces = []
      faces << e.add_face(p[0], p[1], p[2], p[3])
      faces << e.add_face(p[4], p[7], p[6], p[5])
      faces << e.add_face(p[0], p[4], p[5], p[1])
      faces << e.add_face(p[1], p[5], p[6], p[2])
      faces << e.add_face(p[2], p[6], p[7], p[3])
      faces << e.add_face(p[3], p[7], p[4], p[0])

      faces.each do |face|
        face.material = material if material
        face.back_material = material if material
      end

      group
    end

    def self.create_leg(parent_entities, name, x, y, z, radius, height, material = nil)
      group = parent_entities.add_group
      group.name = name

      circle = group.entities.add_circle([x, y, z], Z_AXIS, radius, 24)
      face = group.entities.add_face(circle)
      face.pushpull(height)

      group.entities.grep(Sketchup::Face).each do |face|
        face.material = material if material
        face.back_material = material if material
      end

      group
    end
  end
end