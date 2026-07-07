module FurnitureStudio
  module Materials
    def self.get(name, rgb)
      model = Sketchup.active_model
      material = model.materials[name] || model.materials.add(name)
      material.color = Sketchup::Color.new(rgb[0], rgb[1], rgb[2])
      material
    end
  end
end