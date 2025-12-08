require 'rails_helper'

RSpec.describe TodosController, type: :controller do
  describe "index" do
    before { create_list(:todo, 20) }
    it "returns the list of TODOs" do
      get :index
      expect(response).to render_tempalte(:index)
    end
  end
end
