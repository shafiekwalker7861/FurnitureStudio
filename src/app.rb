module FurnitureStudio
  module App
    def self.find_group_recursive(entities, name)
      entities.grep(Sketchup::Group).each do |group|
        return group if group.name == name

        found = find_group_recursive(group.entities, name)
        return found if found
      end

      nil
    end

    def self.current_project
      find_group_recursive(Sketchup.active_model.entities, "Furniture Studio Project")
    end

    def self.current_furniture
      find_group_recursive(Sketchup.active_model.entities, "Furniture")
    end

    def self.ready?
      !current_furniture.nil?
    end
  end
end