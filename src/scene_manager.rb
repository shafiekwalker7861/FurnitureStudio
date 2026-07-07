module FurnitureStudio
  module SceneManager
    def self.create_scenes
      model = Sketchup.active_model

      scene_names = [
        "01 Perspective",
        "02 Front Elevation",
        "03 Right Elevation",
        "04 Top Plan"
      ]

      model.pages.to_a.each do |page|
        model.pages.erase(page) if scene_names.include?(page.name)
      end

      add_scene("01 Perspective", :iso)
      add_scene("02 Front Elevation", :front)
      add_scene("03 Right Elevation", :right)
      add_scene("04 Top Plan", :top)
    end

    def self.add_scene(name, view_type)
      model = Sketchup.active_model
      view = model.active_view

      case view_type
      when :iso
        view.camera = Sketchup::Camera.new(
          Geom::Point3d.new([3000, -3000, 2200]),
          Geom::Point3d.new([800, 800, 600]),
          Z_AXIS
        )
        view.camera.perspective = true

      when :front
        view.camera = Sketchup::Camera.new(
          Geom::Point3d.new([800, -5000, 700]),
          Geom::Point3d.new([800, 0, 700]),
          Z_AXIS
        )
        view.camera.perspective = false

      when :right
        view.camera = Sketchup::Camera.new(
          Geom::Point3d.new([5000, 800, 700]),
          Geom::Point3d.new([0, 800, 700]),
          Z_AXIS
        )
        view.camera.perspective = false

      when :top
        view.camera = Sketchup::Camera.new(
          Geom::Point3d.new([800, 800, 5000]),
          Geom::Point3d.new([800, 800, 0]),
          Y_AXIS
        )
        view.camera.perspective = false
      end

      view.zoom_extents

      page = model.pages.add(name)
      page.update
      page.name = name
    end
  end
end