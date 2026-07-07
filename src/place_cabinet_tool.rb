module FurnitureStudio
  class PlaceCabinetTool
    VK_ESCAPE = 27
    VK_LEFT = 37
    VK_RIGHT = 39

    def initialize(width, height, depth, shelf_count, door_count)
      @width = width
      @height = height
      @depth = depth
      @shelf_count = shelf_count
      @door_count = door_count
      @rotation = 0
      @input_point = Sketchup::InputPoint.new
    end

    def activate
      Sketchup.status_text = "Click to place cabinet. Use Left/Right Arrow to rotate. Press Esc to exit."
    end

    def deactivate(view)
      view.invalidate if view
      Sketchup.status_text = ""
    end

    def onCancel(reason, view)
      Sketchup.active_model.select_tool(nil)
      view.invalidate if view
    end

    def onMouseMove(flags, x, y, view)
      @input_point.pick(view, x, y)
      view.invalidate
    end

    def onKeyDown(key, repeat, flags, view)
      if key == VK_LEFT || key == VK_RIGHT
        @rotation = (@rotation + 90) % 360
        Sketchup.status_text = "Rotation: #{@rotation}°. Click to place. Use Left/Right Arrow to rotate. Press Esc to exit."
        view.invalidate
      elsif key == VK_ESCAPE
        Sketchup.active_model.select_tool(nil)
      end
    end

    def draw(view)
      return unless @input_point.valid?

      point = @input_point.position
      transform = placement_transform(point)

      raw_points = [
        Geom::Point3d.new(0, 0, 0),
        Geom::Point3d.new(@width, 0, 0),
        Geom::Point3d.new(@width, @depth, 0),
        Geom::Point3d.new(0, @depth, 0)
      ]

      points = raw_points.map { |p| p.transform(transform) }

      view.drawing_color = "blue"
      view.line_width = 2
      view.draw(GL_LINE_LOOP, points)
    end

    def onLButtonDown(flags, x, y, view)
      @input_point.pick(view, x, y)
      return unless @input_point.valid?

      unless FurnitureStudio::App.ready?
        ::UI.messagebox("Create a New Project first.")
        return
      end

      point = @input_point.position
      model = Sketchup.active_model
      furniture_group = FurnitureStudio::App.current_furniture

      model.start_operation("Place Cabinet", true)

      cabinet = FurnitureStudio::Cabinet.generate(
        furniture_group.entities,
        @width,
        @height,
        @depth,
        @shelf_count,
        @door_count
      )

      cabinet.move!(placement_transform(point))

      model.commit_operation
      view.invalidate
    end

    private

    def placement_transform(point)
      angle = @rotation.degrees

      translation = Geom::Transformation.translation(point)
      rotation = Geom::Transformation.rotation(point, Z_AXIS, angle)

      translation * rotation
    end
  end
end