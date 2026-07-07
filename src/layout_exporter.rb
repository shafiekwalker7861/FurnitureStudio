module FurnitureStudio
  module LayoutExporter
    def self.export_a3_sheet
      prompts = [
        "Client Name",
        "Project Name",
        "Drawing Title",
        "Drawing Number",
        "Revision",
        "Designer",
        "Company"
      ]

      defaults = [
        "Client Name",
        "Furniture Project",
        "Cabinet Technical Sheet",
        "FS-001",
        "A",
        "Shafiek Walker",
        "Furniture Studio"
      ]

      input = ::UI.inputbox(prompts, defaults, "LayOut Title Block Setup")
      return unless input

      client_name,
      project_name,
      drawing_title,
      drawing_number,
      revision,
      designer,
      company = input

      model = Sketchup.active_model
      skp_path = model.path

      if skp_path.nil? || skp_path.empty?
        ::UI.messagebox("Please save your SketchUp model first before exporting.")
        return
      end

      model.save

      unless defined?(Layout)
        ::UI.messagebox("LayOut API not available from this SketchUp session.")
        return
      end

      save_path = ::UI.savepanel(
        "Save LayOut File",
        File.dirname(skp_path),
        "#{drawing_number}_technical_A3.layout"
      )

      return unless save_path
      save_path += ".layout" unless save_path.downcase.end_with?(".layout")

      begin
        doc = Layout::Document.new
        page = doc.pages.first
        layer = doc.layers.first

        # Viewports
        add_view(doc, layer, page, skp_path, "02 Front Elevation", 10, 15, 110, 70)
        add_view(doc, layer, page, skp_path, "03 Right Elevation", 125, 15, 55, 70)
        add_view(doc, layer, page, skp_path, "04 Top Plan", 10, 90, 110, 45)
        add_view(doc, layer, page, skp_path, "01 Perspective", 125, 90, 55, 45)

        # Basic title block frame
        #add_rect(doc, layer, page, 10, 145, 170, 45)
        #add_rect(doc, layer, page, 10, 145, 170, 10)
        #add_rect(doc, layer, page, 10, 155, 85, 35)
        #add_rect(doc, layer, page, 95, 155, 85, 35)

        # Labels will come next once viewport export is stable

        doc.save(save_path)

        begin
          system("start \"\" \"#{save_path}\"")
        rescue
          ::UI.openURL("file:///#{save_path.gsub("\\", "/")}")
        end

        ::UI.messagebox("LayOut file created:\n#{save_path}")
      rescue => e
        ::UI.messagebox("LayOut export error:\n#{e.class}\n#{e.message}")
      end
    end

    def self.add_view(doc, layer, page, skp_path, scene_name, x, y, w, h)
      bounds = Geom::Bounds2d.new(x, y, w, h)
      viewport = Layout::SketchUpModel.new(skp_path, bounds)

      scene_index = Sketchup.active_model.pages.find_index { |p| p.name == scene_name }
      viewport.current_scene = scene_index if scene_index

      doc.add_entity(viewport, layer, page)
    end


  end
end