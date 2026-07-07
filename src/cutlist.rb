module FurnitureStudio
  module CutList
    def self.items
      @items ||= []
    end

    def self.clear
      @items = []
    end

    def self.add(name, width, depth, thickness, material, quantity = 1)
      items << {
        name: name,
        width: width.to_mm.round(1),
        depth: depth.to_mm.round(1),
        thickness: thickness.to_mm.round(1),
        material: material,
        quantity: quantity
      }
    end

    def self.show
      if items.empty?
        ::UI.messagebox("No cut list items found.")
        return
      end

      text = "CUT LIST\n\n"

      items.each do |item|
        text += "#{item[:quantity]}x #{item[:name]}\n"
        text += "Size: #{item[:width]} x #{item[:depth]} x #{item[:thickness]} mm\n"
        text += "Material: #{item[:material]}\n\n"
      end

      ::UI.messagebox(text)
    end
  end
end