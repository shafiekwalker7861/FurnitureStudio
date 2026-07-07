require "json"

module FurnitureStudio
  module UI
    def self.show_new_project
      dialog = ::UI::HtmlDialog.new(
        dialog_title: "Furniture Studio",
        preferences_key: "FurnitureStudioProjectDialog",
        scrollable: true,
        resizable: true,
        width: 460,
        height: 720,
        style: ::UI::HtmlDialog::STYLE_DIALOG
      )

      html_path = File.join(File.dirname(__FILE__), "dialogs", "project_dialog.html")
      dialog.set_file(html_path)

      dialog.add_action_callback("create_project") do |_context, json_data|
        data = JSON.parse(json_data)

        FurnitureStudio::CutList.clear

        FurnitureStudio::ProjectManager.create_project(
          data["project_name"],
          data["room_width"].to_f.mm,
          data["room_depth"].to_f.mm,
          data["room_height"].to_f.mm
        )
      end

      dialog.add_action_callback("place_cabinet") do |_context, json_data|
        data = JSON.parse(json_data)

        tool = FurnitureStudio::PlaceCabinetTool.new(
          data["width"].to_f.mm,
          data["height"].to_f.mm,
          data["depth"].to_f.mm,
          data["shelves"].to_i,
          data["doors"].to_i
        )

        Sketchup.active_model.select_tool(tool)
      end

      dialog.add_action_callback("create_scenes") do |_context|
        FurnitureStudio::SceneManager.create_scenes
      end

      dialog.add_action_callback("show_cutlist") do |_context|
        FurnitureStudio::CutList.show
      end
dialog.add_action_callback("export_layout") do |_context|
  FurnitureStudio::LayoutExporter.export_a3_sheet
end
      dialog.show
    end
  end
end