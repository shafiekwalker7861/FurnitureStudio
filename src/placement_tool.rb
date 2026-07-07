module FurnitureStudio
  class PlacementTool

    def initialize(width, height, depth, shelf_count, door_count)
      @width = width
      @height = height
      @depth = depth
      @shelf_count = shelf_count
      @door_count = door_count
      @input_point = Sketchup::InputPoint.new
    end

    def activate
      Sketchup.status_text = "Click in the room to place cabinet."
    end

    def onMouseMove(flags, x, y, view)
      @input_point.pick(view, x, y)
      view.invalidate
    end

    def draw(view)
      return unless @input_point.valid?

      point = @input_point.position

      points = [
        point,
        point + Geom::Vector3d.new(@width, 0, 0),
        point + Geom::Vector3d.new(@width, @depth, 0),
        point + Geom::Vector3d.new(0, @depth, 0)
      ]

      view.drawing_color = "blue"
      view.draw(GL_LINE_LOOP, points)
    end

    def onLButtonDown(flags, x, y, view)
      @input_point.pick(view, x, y)
      return unless @input_point.valid?

      point = @input_point.position
      model = Sketchup.active_model

      furniture_group = find_furniture_group(model)

      unless furniture_group
        ::UI.messagebox("No Furniture group found. Create a New Project first.")
        return
      end

      model.start_operation("Place Cabinet", true)

      cabinet = FurnitureStudio::Cabinet.generate(
        furniture_group.entities,
        @width,
        @height,
        @depth,
        @shelf_count,
        @door_count
      )

      cabinet.move!(
        Geom::Transformation.translation([point.x, point.y, 0])
      )

      model.commit_operation
    end

    def find_furniture_group(model)
      pid = model.get_attribute("FurnitureStudio", "furniture_group_pid")
      return nil unless pid

      model.find_entity_by_persistent_id(pid)
    end

  end
end