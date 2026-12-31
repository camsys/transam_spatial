require 'rails_helper'

# TTPLAT-3113: the map layers panel must render when an active AssetType's class_name names
# no class (as every legacy asset type will after I.6). It used try(:constantize), and try
# does not guard NameError; it now uses safe_constantize.
describe 'maps/_layers_panel.html.haml', :type => :view do
  it 'renders, without raising, when an active AssetType names no class' do
    AssetType.create!(name: '3113 No Such Class', description: '3113 No Such Class', class_name: 'NoSuchClass',
                      display_icon_name: 'fa fa-question', map_icon_name: 'blueIcon', active: true)
    assign(:organization_list, [])

    expect { render :partial => 'maps/layers_panel' }.not_to raise_error
    expect(rendered).to have_content('Layers')
  end
end
