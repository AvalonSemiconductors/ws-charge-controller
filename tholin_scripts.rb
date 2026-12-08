module Tholin
 
  include RBA

  class TholinScriptEnvironment
public
    def remove_labels(layout, relevant_layers, ci, max_hier, curr_hier)
        weh = layout.cell(ci)
        if(curr_hier >= max_hier) then
            relevant_layers.each do |layer|
              #to_delete = Array.new
              #weh.shapes(layer).each do |shape|
                #if(shape.is_text?) then
                  #to_delete.push(shape)
                #end
              #end
              weh.clear(layer)
            end
        end
        weh.each_child_cell do |c|
          remove_labels(layout, relevant_layers, c, max_hier, curr_hier + 1)
        end
    end
    
    def initialize
      app = RBA::Application.instance
      mw = app.main_window
      mw || return
      
      @action = RBA::Action.new
      @action.title = "Erase non-top labels"
      @action.on_triggered do
      begin
        layout = RBA::CellView::active.layout
        relevant_layers = Array.new
        layout.layer_infos.each do |weh|
          if(weh.datatype == 10) then
            relevant_layers.push(weh)
          end
        end
        RBA::MessageBox.warning("DEBUG", "weh #{relevant_layers.length}", RBA::MessageBox.b_ok)
        layout.each_top_cell do |c|
          remove_labels(layout, relevant_layers, c, 1, 0)
        end
      end
      end
      
      menu = mw.menu
      menu.delete_item("tools_menu.tholin_submenu")
      menu.insert_separator("tools_menu.end", "tholin_group")
      menu.insert_menu("tools_menu.end", "tholin_submenu", "Tholin’s Scripts")
      menu.insert_item("tools_menu.tholin_submenu.end", "tholin_erase_labels", @action)
    end
  end
  
  TholinScriptEnvironment.new()
end
